# from odoo import models, fields, api
# from dateutil.relativedelta import relativedelta
# from datetime import datetime

# class student(models.Model):
#     _name = 'school.student'
#     _description = 'Modelo donde se almacenan los alumnos'

#     name = fields.Char()
#     surname = fields.Char()
#     birthday= fields.Date()
#     age = fields.Integer(compute='_calcular_edad')
#     gender= fields.Selection ([
#         ('1', 'Femenimo'),
#         ('2', 'Masculino')
#     ])
#     province = fields.Char()
#     dni = fields.Char()
#     subject_id = fields.Many2many('school.subject')
#     photo = fields.Image(max_width=200, max_height=200)

#     @api.depends('birthday') 
#         Funcion para calcular el valor de urgente 
#     def _calcular_edad(self): 
#         for alumno in self:
#             alumno.age=relativedelta(datetime.today(),alumno.birthday).years
                            
# class subject(models.Model):
#     _name = 'school.subject'
#     _description = 'Modelo donde se almacenan las asignaturas'

#     name = fields.Char()
    
#     level= fields.Selection ([
#         ('1', 'Primero'),
#         ('2', 'Segundo')
#     ])

#     student_ids = fields.Many2many('school.student')
#     teacher_id = fields.Many2one('school.teacher')
#     departament_teacher= fields.Char(related='teacher_id.department')

# class teacher(models.Model):
#     _name = 'school.teacher'
#     _description = 'Modelo donde se almacenan los profesores'
#    _rec_name= 'id'

#     name = fields.Char()
#     subject_ids = fields.One2many('school.subject','teacher_id')
#     department = fields.Char()

#     hora1=fields.Datetime(default=lambda self: fields.Datetime.now()) 
#     hora2=fields.Datetime(default=fields.Datetime.now()) 
