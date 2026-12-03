Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2BC2606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mi7ZzWly
Received: by kanga.kvack.org (Postfix)
	id DC21D6B05C7; Thu,  3 Dec 2026 07:34:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D99486B05C8; Thu,  3 Dec 2026 07:34:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAEF06B05C9; Thu,  3 Dec 2026 07:34:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A360B6B05C7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:34:23 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1D2EC80483
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:34:23 +0000 (UTC)
X-FDA: 85502614806.18.EDEBEB1
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	by imf01.hostedemail.com (Postfix) with ESMTP id 532A840003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:34:19 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mi7ZzWly;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.60 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301261;
	b=aWVwMOf9VmsoMQ59C0HHv99ll2W9mh/4QWzxCzFC8i2tNMpPYmSgF/nUy319YG36hG+slG
	dhQ1q0LVMI1PuEjAQ58LTRgk8TfY/z65+MlQ/G3eaEwqKpf7GBkAhybKNxOkAcjMu2nqRo
	xaGcnS0dhcrvN1Oiemg1KtEwvVOCnjw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VXvFmXVRiToCaEnasV2EhZYiL6oHgZ3/BDt2ppsZNzs=;
	b=v6PCHJ3zqeUFjk8jv7TUbnxarXDpIR2oYN8ataKsUumYWJAFDdBigYZstovs1U+LkB6UYS
	4HFwXyE39JwnOvWmCTopEhuGTP3vZEZ6bYIAgh2PeSOLeLC01BxtX413t4ROPaKVnCmZoR
	GAdelqzekYnQeNCCE3IvnSUBERk1/zw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mi7ZzWly;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.60 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=XDOlqQTCGZuer/w6sNft3R9lXOC/l62dyIxngfDtDS8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796301256; v=1; x=1796906056;
 b=mi7ZzWlyRoFlAcL5XZ8AUGxyZQaGV+lLEKkzfr4MLn5rD8BBrLvfNxughMBgnVX85tddE37x
 XsX68Oxs9tduXliprbBYK/TAyE0XYYxa9hyj/N7MJVlsOjIxvvGvY/ZSYq+b6z4+1NsUrsFlkoq
 SpmFEKGcEKHNg6OPjFe39q34=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5a2c9e702ca6cc7f;
	Thu, 03 Dec 2026 12:34:16 +0000
X-Mizu-Trace-ID: 5a2c9e702ca6cc7f
X-Migadu-Flow: FLOW_OUT
Message-ID: <c5a50143-912f-4555-a002-b37651a4ff81@linux.dev>
Date: Thu, 3 Dec 2026 20:34:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 Mike Christie <michael.christie@oracle.com>,
 Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, linux-mm@kvack.org,
 akpm@linux-foundation.org, cuitao@kylinos.cn
Subject: Re: [PATCH v3] vhost: account the per-device kernel allocations to
 memcg
To: "Michael S. Tsirkin" <mst@redhat.com>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
 <20261203070711-mutt-send-email-mst@kernel.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261203070711-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: d7hywpywsfa9pqgq57q4b4wz5pokndah
X-Rspamd-Queue-Id: 532A840003
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796301259-467062
X-HE-Meta: U2FsdGVkX180pw4eq6Lz0VCh/1qAoFuGp1DHOfDViU8Srrmy5u5lcmx5av7E04Vn9u4WTtffCNKzYXuyuRbhKm1zvIz9jORlBXdTkImUOveXraHW1pgEWv+dHx8LakLfybAgW9FYYTlJ3v7sU1ee05ITMSvnWN6tSw0Ap8Je7I5CWZGMAQ0eKsZfgvWl4cT5vQf9NRCmrP5Xwn/lY9bYNCrnIznapFrLMQPeRMF1xc9he1O84qJR44QEWIF8sodbfvYwdAIknSoALO2jXkgV060OAI21F8g0VHm4Myl0OnsXCNwEPp/F8XFcJ13wM/+yyGhLjEEEuVChSuweYSMAPluHcTSwY2jKi1YDEzCZ6NHfNME/R8k2PHoutJlpwnI1hzYCq7H8+u48LyA/Qjt5+nT6P0MDUJw/VdxjbzYFKDulbfR5G/xyPgrvI/0+JJDfCBOqyUnvwlUt7WZaWv37U7bzNxzvhn7O5rTu+nDU1C7pg686yUoF3eGbVYeGXwOfhNJAT1JWCBOizT5MNsCa269lkR+OIbRxjfJyG61+K/Y9cFQ/YqFlrdqfijavOGc5yvgRUk+jepJAl5j3OMy99vSNDraKgTGCdx+k+wshP3gIYLIf2gB7rIQcvrACsgPtjs4fvhvLzQGCvhMkIJLqDqOOJTuhX8qT76Y/GzX43qHKHDTpq+MUglpDde9gp3VvHSNPb3KlSurvgFDJGzihiHbmENn8iYlm+VmGmN9m6615xNR7C7IDfF90d+ul9sRVZ2r6RiORKGaW0oSOv/zNyvz+sJ2lB94QLo8ACNdg+H6odgh/keWxGqeEGcUVQXZNYXVJhgM+M7zGh6alAgNiyJs0l7nUCz9AGhTEXVZQiFw4hdEcYD/uyCRM46szkpWzbE7rWP7ZWKwnLecQcNX21oaOykJdBQvFEmKfQmWgSpOWsECaHjc/96Ocjmy2G0NWaezTV/lEPCaz4vJ67Pu
 Dnh0Xkij
 rlwyqvOtUW+oIOjdtDKXP3rxmPvKNh4DyvSE19JbZa32W5JERbYwqKWzM8s8REjFKAVDJuDpUUwI3/DFhie7z/zMDRz2hLKy2JyrLNRRv/AqlFz0WU17Wi1JJ/pJoxLsyLZ/JLsxnZe/RGhhE6kpTW7BkjlZZyNtn067JbjgfRQ9ZQIleEHFl5BbD3kXCuK/t1WodGVUz7/6JXBU/GRthU2Pau0AKvRC5j91RUijL9/+UvrjsovRkgsrqrUe3RvXFTWZIuakmKivVYG/Kv+ilSzKXLzm5gXykfWHbwxJHFP+fHWqN6TTIB4g0uPjy2tYme5jbar4RRp5GTR5ASdB5qLDoGNZDSSf10jDX2/Na8apMcJixOaYouHV/jL5nL5vgL4optOnpXwpjxWQ3cZKP8lErXLvYYB2u2jBzwIRUO8yhH/urb/d8GXiPWoLhdHilGEyBnMQKHwgPt4eTd3NtWgngeSHF5sLI5W9yhhWBrEHesTorFVdIUw2YL217M652i9rCWMpWy5oUeAtUaDlyOqKD3GSAFDDQZu4xAa7j1gRclAqXNnIRL4AgBSIBJhokdMatcxTDjNKG1Jyb8vwUkasvhsZwOz9bRuUp3bZP0gEDlRAGgmm/TbWA8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Michael

在 2026/12/3 20:07, Michael S. Tsirkin 写道:
> On Thu, Dec 03, 2026 at 08:01:06PM +0800, Tao Cui wrote:
>> From: Tao Cui <cuitao@kylinos.cn>
>>
>> Everything except the worker struct is allocated with plain GFP:
>> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
>> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
>> count, the pending message nodes, the vhost_net/vhost_vsock device
>> structs with their fallback to vmalloc, the vhost-scsi device struct
>> and its vq arrays at open, the per-vq tag bitmap and command pools
>> sized by max_cmds and inline_sg_cnt, the target array at
>> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
>> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
>> sized by config.len.  The worker has been accounted since the
>> vhost_task conversion.
>>
>> A container that can open /dev/vhost-net, /dev/vhost-vsock,
>> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
>> with passthrough, holds roughly 150KB of resident kernel memory per
>> device after SET_OWNER, and a vhost-scsi device holds a few hundred
>> KB more once its per-vq command pools are built.  Charge the rest the
>> same way the worker already is.  Per-command allocations in the
>> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
>> which drivers/vdpa also calls, stay uncharged.
>>
>> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>> Acked-by: Bobby Eshleman <bobbyeshleman@meta.com>
>> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> 
> 
> what tree is this against?
> 
> error: sha1 information is lacking or useless (drivers/vhost/net.c).
> 
next-20261202, it's under the --- in the changelog, easy to miss,
sorry.

Both sides have moved since then: your tree got the used-ring batch
revert, the busy poll fix and the vdpa iotlb changes, while -next
picked up the vsock guest_cid annotations, the mmap_prepare conversion
and the kmalloc_obj refresh that turned the vq->nheads allocation into
kmalloc_array().  The only one that touches this patch is the nheads
one, v4 keeps your kmalloc_array() form and just adds the flag.

v4 against vhost.git linux-next follows in a minute.

Thanks,
Tao
> 
> 
>> ---
>> Changes in v3:
>> - extend the accounting to the vhost-scsi and vhost-vdpa backends,
>>   whose allocations follow the same per-device pattern, per Stefano's
>>   review on v2
>> - rebased on next-20261202; the net/vsock/vhost.c hunks are identical
>>   to v2, carrying Michael's and Bobby's acks from the earlier versions
>> Link to v2: https://lore.kernel.org/r/20261120054517.526275-1-cui.tao@linux.dev
>>
>> Changes in v2:
>> - rebased on next-20261118, where the vq->nheads allocation now uses
>>   kmalloc_objs(); the flag addition follows the new form.  No
>>   functional change.  Carries Michael's Acked-by from v1.
>> Link to v1: https://lore.kernel.org/r/20261106131829.3228926-4-cui.tao@linux.dev
>> ---
>>  drivers/vhost/net.c   | 14 ++++++++------
>>  drivers/vhost/scsi.c  | 23 +++++++++++++----------
>>  drivers/vhost/vdpa.c  | 14 ++++++++------
>>  drivers/vhost/vhost.c | 17 +++++++++++------
>>  drivers/vhost/vsock.c |  5 +++--
>>  5 files changed, 43 insertions(+), 30 deletions(-)
>>
>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>> index 2adfe3678f76..36f76327610b 100644
>> --- a/drivers/vhost/net.c
>> +++ b/drivers/vhost/net.c
>> @@ -249,7 +249,7 @@ vhost_net_ubuf_alloc(struct vhost_virtqueue *vq, bool zcopy)
>>  	/* No zero copy backend? Nothing to count. */
>>  	if (!zcopy)
>>  		return NULL;
>> -	ubufs = kmalloc_obj(*ubufs);
>> +	ubufs = kmalloc_obj(*ubufs, GFP_KERNEL_ACCOUNT);
>>  	if (!ubufs)
>>  		return ERR_PTR(-ENOMEM);
>>  	atomic_set(&ubufs->refcount, 1);
>> @@ -302,7 +302,8 @@ static int vhost_net_set_ubuf_info(struct vhost_net *n)
>>  		if (!zcopy)
>>  			continue;
>>  		n->vqs[i].ubuf_info =
>> -			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV);
>> +			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV,
>> +				     GFP_KERNEL_ACCOUNT);
>>  		if  (!n->vqs[i].ubuf_info)
>>  			goto err;
>>  	}
>> @@ -1340,17 +1341,18 @@ static int vhost_net_open(struct inode *inode, struct file *f)
>>  	struct xdp_buff *xdp;
>>  	int i;
>>  
>> -	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
>> +	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
>> +			 __GFP_ACCOUNT);
>>  	if (!n)
>>  		return -ENOMEM;
>> -	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX);
>> +	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX, GFP_KERNEL_ACCOUNT);
>>  	if (!vqs) {
>>  		kvfree(n);
>>  		return -ENOMEM;
>>  	}
>>  
>>  	queue = kmalloc_array(VHOST_NET_BATCH, sizeof(void *),
>> -			      GFP_KERNEL);
>> +			      GFP_KERNEL_ACCOUNT);
>>  	if (!queue) {
>>  		kfree(vqs);
>>  		kvfree(n);
>> @@ -1358,7 +1360,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
>>  	}
>>  	n->vqs[VHOST_NET_VQ_RX].rxq.queue = queue;
>>  
>> -	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH);
>> +	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH, GFP_KERNEL_ACCOUNT);
>>  	if (!xdp) {
>>  		kfree(vqs);
>>  		kvfree(n);
>> diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
>> index 8beeff06a7a7..ca1bbb95f4a5 100644
>> --- a/drivers/vhost/scsi.c
>> +++ b/drivers/vhost/scsi.c
>> @@ -2020,18 +2020,19 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>>  	if (svq->scsi_cmds)
>>  		return 0;
>>  
>> -	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL,
>> +	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL_ACCOUNT,
>>  			      NUMA_NO_NODE, false, true))
>>  		return -ENOMEM;
>>  	svq->max_cmds = max_cmds;
>>  
>> -	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds);
>> +	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds, GFP_KERNEL_ACCOUNT);
>>  	if (!svq->scsi_cmds) {
>>  		sbitmap_free(&svq->scsi_tags);
>>  		return -ENOMEM;
>>  	}
>>  
>> -	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES);
>> +	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES,
>> +				   GFP_KERNEL_ACCOUNT);
>>  	if (!svq->upages)
>>  		goto out;
>>  
>> @@ -2040,7 +2041,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>>  
>>  		if (vs->inline_sg_cnt) {
>>  			tv_cmd->sgl = kzalloc_objs(struct scatterlist,
>> -						   vs->inline_sg_cnt);
>> +						   vs->inline_sg_cnt,
>> +						   GFP_KERNEL_ACCOUNT);
>>  			if (!tv_cmd->sgl) {
>>  				pr_err("Unable to allocate tv_cmd->sgl\n");
>>  				goto out;
>> @@ -2050,7 +2052,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
>>  		if (vhost_has_feature(vq, VIRTIO_SCSI_F_T10_PI) &&
>>  		    vs->inline_sg_cnt) {
>>  			tv_cmd->prot_sgl = kzalloc_objs(struct scatterlist,
>> -							vs->inline_sg_cnt);
>> +							vs->inline_sg_cnt,
>> +							GFP_KERNEL_ACCOUNT);
>>  			if (!tv_cmd->prot_sgl) {
>>  				pr_err("Unable to allocate tv_cmd->prot_sgl\n");
>>  				goto out;
>> @@ -2101,7 +2104,7 @@ vhost_scsi_set_endpoint(struct vhost_scsi *vs,
>>  	}
>>  
>>  	len = sizeof(vs_tpg[0]) * VHOST_SCSI_MAX_TARGET;
>> -	vs_tpg = kzalloc(len, GFP_KERNEL);
>> +	vs_tpg = kzalloc(len, GFP_KERNEL_ACCOUNT);
>>  	if (!vs_tpg) {
>>  		ret = -ENOMEM;
>>  		goto out;
>> @@ -2380,7 +2383,7 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
>>  	struct vhost_virtqueue **vqs;
>>  	int r = -ENOMEM, i, nvqs;
>>  
>> -	vs = kvzalloc_obj(*vs);
>> +	vs = kvzalloc_obj(*vs, GFP_KERNEL_ACCOUNT);
>>  	if (!vs)
>>  		goto err_vs;
>>  	vs->inline_sg_cnt = vhost_scsi_inline_sg_cnt;
>> @@ -2389,15 +2392,15 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
>>  	nvqs += VHOST_SCSI_VQ_IO;
>>  
>>  	vs->old_inflight = kmalloc_objs(*vs->old_inflight, nvqs,
>> -					GFP_KERNEL | __GFP_ZERO);
>> +					GFP_KERNEL_ACCOUNT | __GFP_ZERO);
>>  	if (!vs->old_inflight)
>>  		goto err_inflight;
>>  
>> -	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs);
>> +	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs, GFP_KERNEL_ACCOUNT);
>>  	if (!vs->vqs)
>>  		goto err_vqs;
>>  
>> -	vqs = kmalloc_objs(*vqs, nvqs);
>> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
>>  	if (!vqs)
>>  		goto err_local_vqs;
>>  
>> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
>> index c729efd108d0..9a5bd454fe7b 100644
>> --- a/drivers/vhost/vdpa.c
>> +++ b/drivers/vhost/vdpa.c
>> @@ -120,7 +120,7 @@ static struct vhost_vdpa_as *vhost_vdpa_alloc_as(struct vhost_vdpa *v, u32 asid)
>>  	if (max_iotlb_entries <= 0)
>>  		return NULL;
>>  
>> -	as = kmalloc_obj(*as);
>> +	as = kmalloc_obj(*as, GFP_KERNEL_ACCOUNT);
>>  	if (!as)
>>  		return NULL;
>>  
>> @@ -385,7 +385,7 @@ static long vhost_vdpa_get_config(struct vhost_vdpa *v,
>>  		return -EFAULT;
>>  	if (vhost_vdpa_config_validate(v, &config))
>>  		return -EINVAL;
>> -	buf = kvzalloc(config.len, GFP_KERNEL);
>> +	buf = kvzalloc(config.len, GFP_KERNEL_ACCOUNT);
>>  	if (!buf)
>>  		return -ENOMEM;
>>  
>> @@ -1159,7 +1159,7 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
>>  			!(vma->vm_flags & (VM_IO | VM_PFNMAP))))
>>  			goto next;
>>  
>> -		map_file = kzalloc_obj(*map_file);
>> +		map_file = kzalloc_obj(*map_file, GFP_KERNEL_ACCOUNT);
>>  		if (!map_file) {
>>  			ret = -ENOMEM;
>>  			break;
>> @@ -1521,7 +1521,7 @@ static int vhost_vdpa_open(struct inode *inode, struct file *filep)
>>  	if (r)
>>  		goto err;
>>  
>> -	vqs = kmalloc_objs(*vqs, nvqs);
>> +	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
>>  	if (!vqs) {
>>  		r = -ENOMEM;
>>  		goto err;
>> @@ -1689,7 +1689,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
>>  	    (vdpa->ngroups > 1 || vdpa->nas > 1))
>>  		return -EOPNOTSUPP;
>>  
>> -	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
>> +	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
>> +			__GFP_ACCOUNT);
>>  	if (!v)
>>  		return -ENOMEM;
>>  
>> @@ -1711,7 +1712,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
>>  	v->dev.release = vhost_vdpa_release_dev;
>>  	v->dev.parent = &vdpa->dev;
>>  	v->dev.devt = MKDEV(MAJOR(vhost_vdpa_major), minor);
>> -	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs);
>> +	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs,
>> +			      GFP_KERNEL_ACCOUNT);
>>  	if (!v->vqs) {
>>  		r = -ENOMEM;
>>  		goto err;
>> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>> index 2d0238aacc6a..f62ff9e5aa24 100644
>> --- a/drivers/vhost/vhost.c
>> +++ b/drivers/vhost/vhost.c
>> @@ -526,10 +526,14 @@ static long vhost_dev_alloc_iovecs(struct vhost_dev *dev)
>>  
>>  	for (i = 0; i < dev->nvqs; ++i) {
>>  		vq = dev->vqs[i];
>> -		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV);
>> -		vq->log = kmalloc_objs(*vq->log, dev->iov_limit);
>> -		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit);
>> -		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit);
>> +		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV,
>> +					    GFP_KERNEL_ACCOUNT);
>> +		vq->log = kmalloc_objs(*vq->log, dev->iov_limit,
>> +				       GFP_KERNEL_ACCOUNT);
>> +		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit,
>> +					 GFP_KERNEL_ACCOUNT);
>> +		vq->nheads = kmalloc_objs(*vq->nheads, dev->iov_limit,
>> +					  GFP_KERNEL_ACCOUNT);
>>  		if (!vq->indirect || !vq->log || !vq->heads || !vq->nheads)
>>  			goto err_nomem;
>>  	}
>> @@ -2052,7 +2056,8 @@ static long vhost_set_memory(struct vhost_dev *d, struct vhost_memory __user *m)
>>  		return -E2BIG;
>>  	if (max_iotlb_entries <= 0)
>>  		return -EINVAL;
>> -	newmem = kvzalloc_flex(*newmem, regions, mem.nregions);
>> +	newmem = kvzalloc_flex(*newmem, regions, mem.nregions,
>> +			       GFP_KERNEL_ACCOUNT);
>>  	if (!newmem)
>>  		return -ENOMEM;
>>  
>> @@ -3414,7 +3419,7 @@ EXPORT_SYMBOL_GPL(vhost_disable_notify);
>>  struct vhost_msg_node *vhost_new_msg(struct vhost_virtqueue *vq, int type)
>>  {
>>  	/* Make sure all padding within the structure is initialized. */
>> -	struct vhost_msg_node *node = kzalloc_obj(*node);
>> +	struct vhost_msg_node *node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
>>  	if (!node)
>>  		return NULL;
>>  
>> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>> index 03a3b833640d..b31262a2b11f 100644
>> --- a/drivers/vhost/vsock.c
>> +++ b/drivers/vhost/vsock.c
>> @@ -719,11 +719,12 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
>>  	/* This struct is large and allocation could fail, fall back to vmalloc
>>  	 * if there is no other way.
>>  	 */
>> -	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
>> +	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
>> +			     __GFP_ACCOUNT);
>>  	if (!vsock)
>>  		return -ENOMEM;
>>  
>> -	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs));
>> +	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs), GFP_KERNEL_ACCOUNT);
>>  	if (!vqs) {
>>  		ret = -ENOMEM;
>>  		goto out;


