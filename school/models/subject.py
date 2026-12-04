from odoo import models, fields, api
                            
class subject(models.Model):
    _name = 'school.subject'
    _description = 'Modelo donde se almacenan las asignaturas'

    name = fields.Char()
    
    level= fields.Selection ([
        ('1', 'Primero'),
        ('2', 'Segundo')
    ])

   # student_ids = fields.Many2many('school.student')
    note_ids=  fields.One2many('school.note','subject_id')
    teacher_id = fields.Many2one('school.teacher')
    departament_teacher= fields.Char(related='teacher_id.department')
    course_id = fields.Many2one('school.course')