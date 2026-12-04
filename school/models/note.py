from odoo import models, fields, api
                            
class note(models.Model):
    _name = 'school.note'
    _description = 'Modelo donde se almacenan las notas'
    _rec_name= 'note'

    subject_id=fields.Many2one('school.subject')
    student_id=fields.Many2one('school.student')
    level_subject = fields.Selection(related="subject_id.level")
    student_level = fields.Selection(related="student_id.level")
    note= fields.Integer()
