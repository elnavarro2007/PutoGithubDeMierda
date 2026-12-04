from datetime import date

from odoo import models, fields, api


class course(models.Model):
    _name = 'school.course'
    _description = 'Modelo donde se almacenan los cursos'


    name = fields.Char()
    subject_id = fields.One2many('school.subject','course_id')
    date_start=fields.Datetime()
    date_end=fields.Datetime()
