from odoo import models, fields, api


class teacher(models.Model):
    _name = 'school.teacher'
    _description = 'Modelo donde se almacenan los profesores'
   # _rec_name= 'id'

    name = fields.Char()
    subject_ids = fields.One2many('school.subject','teacher_id')
    department = fields.Char()

    hora1=fields.Datetime(default=lambda self: fields.Datetime.now()) 
    hora2=fields.Datetime(default=fields.Datetime.now()) 
