import request from '@/utils/request'

/**
 * 获取提现申请列表（管理员）
 */
export function getWithdrawalList(params) {
  return request({
    url: '/admin/withdrawal/list',
    method: 'get',
    params
  })
}

/**
 * 审核提现申请（通过 / 驳回）
 */
export function auditWithdrawal(data) {
  return request({
    url: '/admin/withdrawal/audit',
    method: 'post',
    data
  })
}

/**
 * 标记提现已到账
 */
export function markWithdrawalTransferred(id) {
  return request({
    url: `/admin/withdrawal/transfer/${id}`,
    method: 'post'
  })
}

