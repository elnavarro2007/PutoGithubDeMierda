from email.policy import default
import random
import string

from odoo import models, fields, api
from dateutil.relativedelta import relativedelta
from datetime import datetime
from odoo.exceptions import ValidationError

class student(models.Model):
    _name = 'school.student'
    _description = 'Modelo donde se almacenan los alumnos'

    name = fields.Char()
    surname = fields.Char()
    birthday= fields.Date()
    age = fields.Integer(compute='_calcular_edad', store=True)

    gender= fields.Selection ([
        ('1', 'Femenimo'),
        ('2', 'Masculino')
    ])
    province = fields.Char()
    dni = fields.Char()
    note_ids = fields.One2many('school.note', 'student_id')
    #subject_id = fields.Many2many('school.subject')
    photo = fields.Image(max_width=200, max_height=200)
    approved = fields.Boolean(default = False)
    password = fields.Char()

    level = fields.Selection([('1','Primero'),('2','Segundo')])

    state = fields.Selection([('1','Prematricula'),('2','Matriculado'),('3','ExAlumno') ])

    def _get_default_country(self):
        codigo = self.env.company.country_id.code
        country = self.env["res.country"].search(['code','=',codigo])

        return country
    nationality = fields.Many2one('res.country',default=68)

    @api.depends('birthday') 
        #Funcion para calcular el valor de urgente 
    def _calcular_edad(self): 
        for alumno in self:
            alumno.age=relativedelta(datetime.today(),alumno.birthday).years
                            
    # Restricción UNIQUE en Odoo 19
    _dni_uniq = models.Constraint(
        'unique(dni)', 
        'El dni ya existe, debe ser único.'
    )

    # Restricción CHECK en Odoo 19
    _LENGTH_DNI_check = models.Constraint(
        'CHECK(LENGTH(dni) >= 3)', 
        'El dni debe tener 3 digitos.'
    )         

    def regenerar_passwd (self):
        for alumno in self:
            aux=""
            for i in range (0,6):
                aux +=random.choice(string.ascii_letters)
            alumno.password=aux 