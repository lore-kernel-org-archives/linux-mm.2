Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE592606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 07:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsWNU2d3
Received: by kanga.kvack.org (Postfix)
	id C73256B06DA; Fri, 18 Dec 2026 02:08:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C24186B06DC; Fri, 18 Dec 2026 02:08:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B12636B06DD; Fri, 18 Dec 2026 02:08:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 836456B06DA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:08:15 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 577861A0662
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:08:14 +0000 (UTC)
X-FDA: 85556224908.01.A4E76D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 790B040005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:08:12 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UsWNU2d3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sumit.garg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797577692;
	b=5taXrF+i8T8xM5Z+m3wWmr1zCkLgHXdGAL0dM0WvQ0/+bcxpMb1xhVWML1RZSmADXXpWm1
	E5PMgOVH9Lzxc0Ll4eBHzg9yxXDAjrGt/mqahYs7OVjKLdds09PkQP1A/TqXxc63hMCPeI
	QpzeKkC8HDBZ7AdpSfclB0BPCwTxk9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797577692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I6TKy5OQm5KJX3EV4BLBR6eC7Ocj7exfzmq8Nws1Tp4=;
	b=dASV5tMTnumFJvM0v1hh6leDvQUlu9hXRGsb0sC1qTgtwCVHPHgQARVQb+N1K+y8K7YZfl
	lspU42b51QUqeOc0ZJFjEDCOUnd5tjrZUF47Q+2Y5wtvfRvP/r9HXfQGD3o1cyqGIY6Upf
	nUB6q3UWcdCSVE4slBIFOTQs6ta2hBQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UsWNU2d3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sumit.garg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A7C0457F7;
	Fri, 18 Dec 2026 07:08:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639151F000D9;
	Fri, 18 Dec 2026 07:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577691;
	bh=I6TKy5OQm5KJX3EV4BLBR6eC7Ocj7exfzmq8Nws1Tp4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UsWNU2d3avG0Y8OG1HepkNAUUXro8It1u//t4xlNIr/5BkDu7F8Og+jnoKQh5NAyx
	 UIj260rPYnVUtQqcXjgf3+BgLXyO2GiQFf34I8wY6Irw+rNf7MZVjZjxdHbvs2EoTa
	 0T95F6GC8MjqMGR86CYyYuRSvZtnbrHx2qAHHxjqbjq+DvwNo9c6dnqXDK+OSgYuD8
	 7HmRPTQE+mYAUCRiLte5junWhvDL75hft9N9xs5zx9/ftLpF8nJR0oNbhEevSGaFTz
	 tpV3kolHA75XT4TJG99nv1EsAgPDatG4X7orxzKXki4QZ0z9HBx4np4/oM4cC1I+mT
	 0oVsbbe9HNvyg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 2/7] dma-heap: charge dma-buf memory via explicit
 memcg
From: Sumit Garg <sumit.garg@kernel.org>
To: Albert Esteve <aesteve@redhat.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Brian Starkey <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>, 
 "T.J. Mercier" <tjmercier@google.com>, 
 Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>, 
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>, 
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>, airlied@gmail.com, 
 cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
 linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
 selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 op-tee@lists.trustedfirmware.org, echanude@redhat.com, mripard@kernel.org
In-Reply-To: <20261124-v2_20230123_tjmercier_google_com-v6-2-dce12fa03ad6@redhat.com>
References: <20261124-v2_20230123_tjmercier_google_com-v6-0-dce12fa03ad6@redhat.com>
 <20261124-v2_20230123_tjmercier_google_com-v6-2-dce12fa03ad6@redhat.com>
Date: Fri, 18 Dec 2026 12:37:51 +0530
Message-Id: <179757767120.126338.6845410529077089945.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10307;
 i=sumit.garg@kernel.org; h=from:subject:message-id;
 bh=FVf2oPIMh01hnMstY8raWHzP5LIsGo5o6weYPoSl5LA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVbp96mDQ1evd0nvj3QVtVOI488mMNTPtx1ufdv3ca2
 7we39ia01HKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATMZZlZLjrkn5Fe9ptH65r
 XYc0GK42xrt+i+dyWJS0XG3hyuyaKU2MDA/39TK84vyg4MUWF3/p7TSlInbpDXfYtq35vb7/dKv
 kNWYA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 790B040005
X-Stat-Signature: 5fko1iqmwj8jwaoowqnkna7f4awtszx6
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797577692-102131
X-HE-Meta: U2FsdGVkX19dAv2jynKDpwZVxBejn9ypR6TylRPcvKwORdV0LUYk9WvfZ9TeR+Srw831xvrGMTm69aadhcanT6/sZS98IXT5G4RDgvsTlaoVLOXijR9K5YRrRarbcFLIPvGABjHb8zVaxoNxNb+q1P+4lRgDx6DMlDYr1FEkkhCjirVceqYCJxmRqvDuwcAETDdKeLGUdu8pCsLxk7lefIgoRgfzB7P5VhHWqNWIynhZKE97o9ZxekFoHDgptiCSP7GpUnZsfkj1MoNkMAsw567bo3N97P26VB7vJQ7owCJk3iGT9N+HSF20/hiJVjUty1bPG0T5+o016jR5WQlqxZAuNwBztHCQ0tDGobVwKtGCmxBBMQeY38cT/zzahte14XXlkiWznU5QIoF6SOPLcmerkQ8sKmzSYIbWezxdKHyee/iB3DXAJHrc3P/1sSnB/nol8rcDVp++tI0WAMdrfyl4K4i3taqJ7wrW0Sb2rsXIJ5eB3x21+/uh1+0vVj8ybdw2vgPnKV+aHYnBOrxz7PZgwvXbxHhFvFsZt4Hmhs3PCn1ygXrcMtQ6yh4m9G7HpCpi2ngEibtmD7r1ASzHmLTEtGJAiB40ZMd5VkAdsXl6lBaAAxfwcnZSO3LWpvie8Tupv6Fr2FliledAxvAibghMCDSLUhqLanKwxuQJaGwxWTZP9kYrFGAOSOkHJJx96cffDsgO3UlAgylk5/oro86o09mejhLrm1WKYWoui96xQ/Hh4MV2oTerwz/tElk0AW90siN3zplBvbAw19OuBSmV80Qoh3wDbfvPFGMpnlY9juNFWRdctwOWQU4K+VbMSfvtQH+BMFfYjs0dCIX2yxMMmuA7ebKWfvZIMUvWV72MPmMzkyhGZbGAOFf/IQDPM5jcuvaNVvo37YjmFo3Gjf98GNEPdtTWiL7OfHZgNfWYEi8RmojL1B4TtCkR4q2pIpL8nSgvAF5CKIA7iZp
 ZfWxpdN0
 PoHiA0XKhA4HF1jW1xshx8hE3qPYu89JZhNnhe8cRBkN0AojDmhF9ry319d2kjIl8o8YaornlRd9isaM40TSUyWTgvV0Wz8BcACz0OH/JIK+OFC5CRmJEc3JkSvo94W+hEQnjXsewr/PAuH9DwWIB0F7ZWNBV6NVlXMlj0RStZFQKTx+988bH4wIWj3bZRYochNbrmrtRN/dAQBbkf8bunkpWJcMLEfisSoI1UNUvvHzfT1ijT6+0ziB3EHmR7MVFkn74hvuUrMX2QpCSSCGE1SRieuZC85XLFc/OhzEN33fB3y2U3+XFpGNxVYNM6DOHdkkxB8dH33ImPSYlA3wjEZPykEECGV0uYOJc4GlRQ3P48B+b3psyXS3prWtpX78lu/fwCMrlC6fN9TahFCC1HqwF0Q4FC0Hmk3KL7YdYIrGf5jJS/CBhUvqbtdcSxBeLLmZ8AnfWouOox8wzVH7fyXnye6MpQXED8jqWanBiT/9EOfU3pPh4h0zHv5LCfoDT0lmBg5DeoswOMegzWsy3bsxkfHnfDrHmziTc3mT2czQEUruWu61D5JWRKNQzkV7fCLseIJaUSotHaUYKmEQQ8/TjHw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On embedded platforms a central process often allocates dma-buf
> memory on behalf of client applications. Without a way to
> attribute the charge to the requesting client's cgroup, the
> cost lands on the allocator, making per-cgroup memory limits
> ineffective for the actual consumers.
> 
> Add charge_fd to struct dma_heap_allocation_data. When set to
> a valid pidfd or cgroupfd, DMA_HEAP_IOCTL_ALLOC resolves the target
> task's or cgroup's memcg and charges the buffer there via
> obj_cgroup_reserve_dmabuf() inside heap's allocate() callback.
> In the system heap, the object cgroup is passed through
> dma_buf_export_info so that dma_buf_export() stores it and updates
> the MEMCG_DMABUF stat. Without charge_fd, and with the mem_accounting
> module parameter enabled, the buffer is charged to the allocator's own
> cgroup. The __GFP_ACCOUNT flag is removed from system heap allocations
> to avoid double counting. CMA and TEE heaps accept the objcg in the
> callback but ignore it.
> 
> Resolving a charge target outside the caller's own memcg subtree
> requires CAP_SYS_RESOURCE. Without it, any process could charge the
> root cgroup to escape its own limits, or push reclaim and OOM onto
> unrelated cgroups. Charging within the caller's subtree cannot escape
> limits, since descendant usage counts toward the ancestor, and needs
> no privilege.
> 
> Usage examples:
> 
>   1. Central allocator charging to a client at allocation time.
>      The allocator knows the client's PID (e.g., from binder's
>      sender_pid) and uses pidfd to attribute the charge:
> 
>        pid_t client_pid = txn->sender_pid;
>        int pidfd = pidfd_open(client_pid, 0);
> 
>        struct dma_heap_allocation_data alloc = {
>            .len         = buffer_size,
>            .fd_flags    = O_RDWR | O_CLOEXEC,
>            .charge_fd   = pidfd,
>        };
>        ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &alloc);
>        close(pidfd);
>        /* alloc.fd is now charged to client's cgroup */
> 
>   2. Default allocation (no pidfd, mem_accounting=1).
>      When charge_fd is not set and the mem_accounting module
>      parameter is enabled, the buffer is charged to the allocator's
>      own cgroup:
> 
>        struct dma_heap_allocation_data alloc = {
>            .len      = buffer_size,
>            .fd_flags = O_RDWR | O_CLOEXEC,
>        };
>        ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &alloc);
>        /* charged to current process's cgroup */
> 
> Current limitations:
> 
>  - Single-owner model: a dma-buf carries one memcg charge regardless of
>    how many processes share it. Means only the first owner (and exporter)
>    of the shared buffer bears the charge.
>  - Only memcg accounting supported. While this makes sense for system
>    heap buffers, other heaps (e.g., CMA heaps) will require selectively
>    charging also for the dmem controller.
> 
> Signed-off-by: Albert Esteve <aesteve@redhat.com>
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
> index f1f6808c5600..c6bf2e435d74 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1667,8 +1667,10 @@ The following nested keys are defined.
>  		structures.
>  
>  	  dmabuf (npn)
> -		Amount of memory used for exported DMA buffers allocated by the cgroup.
> -		Stays with the allocating cgroup regardless of how the buffer is shared.
> +		Amount of memory used for exported DMA buffers allocated by or on
> +		behalf of the cgroup, this currently includes system heap
> +		allocations. Stays with the cgroup regardless of how the buffer
> +		is shared.
>  
>  	  workingset_refault_anon
>  		Number of refaults of previously evicted anonymous pages.
> diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
> index 945438b88fab..3184e31d9e4c 100644
> --- a/drivers/dma-buf/dma-buf.c
> +++ b/drivers/dma-buf/dma-buf.c
> @@ -750,6 +750,7 @@ struct dma_buf *dma_buf_export(const struct dma_buf_export_info *exp_info)
>  	dmabuf->size = exp_info->size;
>  	dmabuf->exp_name = exp_info->exp_name;
>  	dmabuf->owner = exp_info->owner;
> +	dmabuf->objcg = exp_info->objcg;
>  	spin_lock_init(&dmabuf->name_lock);
>  	init_waitqueue_head(&dmabuf->poll);
>  	dmabuf->cb_in.poll = dmabuf->cb_out.poll = &dmabuf->poll;
> @@ -771,6 +772,8 @@ struct dma_buf *dma_buf_export(const struct dma_buf_export_info *exp_info)
>  
>  	DMA_BUF_TRACE(trace_dma_buf_export, dmabuf);
>  
> +	mem_cgroup_commit_dmabuf(dmabuf);
> +
>  	return dmabuf;
>  
>  err_file:
> diff --git a/drivers/dma-buf/dma-heap.c b/drivers/dma-buf/dma-heap.c
> index 8a6c2b6e0cc6..2f53bc95a45a 100644
> --- a/drivers/dma-buf/dma-heap.c
> +++ b/drivers/dma-buf/dma-heap.c
> @@ -10,6 +10,7 @@
>  #include <linux/device.h>
>  #include <linux/dma-buf.h>
>  #include <linux/dma-heap.h>
> +#include <linux/memcontrol.h>
>  #include <linux/err.h>
>  #include <linux/export.h>
>  #include <linux/list.h>
> @@ -78,6 +79,7 @@ static struct dma_buf *dma_heap_ioctl_allocate(struct file *file, void *data)
>  	struct dma_heap_allocation_data *heap_allocation = data;
>  	struct dma_heap *heap = file->private_data;
>  	struct dma_buf *dmabuf;
> +	struct obj_cgroup *objcg = NULL;
>  	int fd;
>  	size_t len;
>  
> @@ -90,15 +92,34 @@ static struct dma_buf *dma_heap_ioctl_allocate(struct file *file, void *data)
>  	if (heap_allocation->heap_flags & ~DMA_HEAP_VALID_HEAP_FLAGS)
>  		return ERR_PTR(-EINVAL);
>  
> +	if (heap_allocation->__padding != 0)
> +		return ERR_PTR(-EINVAL);
> +
> +	if (heap_allocation->charge_fd) {
> +		objcg = get_obj_cgroup_from_fd(heap_allocation->charge_fd);
> +		if (IS_ERR(objcg))
> +			return ERR_CAST(objcg);
> +	}
> +
> +	if (!objcg && mem_accounting && !mem_cgroup_disabled())
> +		objcg = get_obj_cgroup_from_current();
> +
>  	len = PAGE_ALIGN(heap_allocation->len);
> -	if (!len)
> +	if (!len) {
> +		obj_cgroup_put(objcg);
>  		return ERR_PTR(-EINVAL);
> +	}
>  
>  	dmabuf = heap->ops->allocate(heap, len, heap_allocation->fd_flags,
> -				     heap_allocation->heap_flags);
> +				     heap_allocation->heap_flags, objcg);
>  
> -	if (IS_ERR(dmabuf))
> +	if (IS_ERR(dmabuf)) {
> +		obj_cgroup_put(objcg);
>  		return dmabuf;
> +	}
> +
> +	if (!dmabuf->objcg)
> +		obj_cgroup_put(objcg);
>  
>  	fd = get_unused_fd_flags(heap_allocation->fd_flags);
>  	if (fd < 0) {
> diff --git a/drivers/dma-buf/heaps/cma_heap.c b/drivers/dma-buf/heaps/cma_heap.c
> index 3fb4b946c91a..6c08dc25b177 100644
> --- a/drivers/dma-buf/heaps/cma_heap.c
> +++ b/drivers/dma-buf/heaps/cma_heap.c
> @@ -281,7 +281,8 @@ static const struct dma_buf_ops cma_heap_buf_ops = {
>  static struct dma_buf *cma_heap_allocate(struct dma_heap *heap,
>  					 unsigned long len,
>  					 u32 fd_flags,
> -					 u64 heap_flags)
> +					 u64 heap_flags,
> +					 struct obj_cgroup *objcg)
>  {
>  	struct cma_heap *cma_heap = dma_heap_get_drvdata(heap);
>  	struct cma_heap_buffer *buffer;
> diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
> index c8959eadc71d..ad94bb5be736 100644
> --- a/drivers/dma-buf/heaps/system_heap.c
> +++ b/drivers/dma-buf/heaps/system_heap.c
> @@ -17,6 +17,7 @@
>  #include <linux/err.h>
>  #include <linux/highmem.h>
>  #include <linux/mem_encrypt.h>
> +#include <linux/memcontrol.h>
>  #include <linux/mm.h>
>  #include <linux/set_memory.h>
>  #include <linux/module.h>
> @@ -388,8 +389,6 @@ static struct page *alloc_largest_available(unsigned long size,
>  		if (max_order < orders[i])
>  			continue;
>  		flags = order_flags[i];
> -		if (mem_accounting)
> -			flags |= __GFP_ACCOUNT;
>  		page = alloc_pages(flags, orders[i]);
>  		if (!page)
>  			continue;
> @@ -401,11 +400,13 @@ static struct page *alloc_largest_available(unsigned long size,
>  static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  					    unsigned long len,
>  					    u32 fd_flags,
> -					    u64 heap_flags)
> +					    u64 heap_flags,
> +					    struct obj_cgroup *objcg)
>  {
>  	struct system_heap_buffer *buffer;
>  	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
>  	unsigned long size_remaining = len;
> +	unsigned long nr_pages = PAGE_ALIGN(len) >> PAGE_SHIFT;
>  	unsigned int max_order = orders[0];
>  	struct system_heap_priv *priv = dma_heap_get_drvdata(heap);
>  	bool cc_shared = priv->cc_shared;
> @@ -416,10 +417,15 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  	struct page *page, *tmp_page;
>  	int i, ret = -ENOMEM;
>  
> -	buffer = kzalloc_obj(*buffer);
> -	if (!buffer)
> +	if (!obj_cgroup_reserve_dmabuf(objcg, GFP_KERNEL, nr_pages))
>  		return ERR_PTR(-ENOMEM);
>  
> +	buffer = kzalloc_obj(*buffer);
> +	if (!buffer) {
> +		ret = -ENOMEM;
> +		goto cancel_charge;
> +	}
> +
>  	INIT_LIST_HEAD(&buffer->attachments);
>  	mutex_init(&buffer->lock);
>  	buffer->heap = heap;
> @@ -473,6 +479,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  	exp_info.size = buffer->len;
>  	exp_info.flags = fd_flags;
>  	exp_info.priv = buffer;
> +	exp_info.objcg = objcg;
>  	dmabuf = dma_buf_export(&exp_info);
>  	if (IS_ERR(dmabuf)) {
>  		ret = PTR_ERR(dmabuf);
> @@ -498,6 +505,8 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  	list_for_each_entry_safe(page, tmp_page, &pages, lru)
>  		__free_pages(page, compound_order(page));
>  	kfree(buffer);
> +cancel_charge:
> +	obj_cgroup_cancel_dmabuf(objcg, nr_pages);
>  
>  	return ERR_PTR(ret);
>  }
> diff --git a/drivers/tee/tee_heap.c b/drivers/tee/tee_heap.c
> index 007c00156520..83fd14a0aaec 100644
> --- a/drivers/tee/tee_heap.c
> +++ b/drivers/tee/tee_heap.c
> @@ -167,7 +167,8 @@ static const struct dma_buf_ops tee_heap_buf_ops = {
>  
>  static struct dma_buf *tee_dma_heap_alloc(struct dma_heap *heap,
>  					  unsigned long len, u32 fd_flags,
> -					  u64 heap_flags)
> +					  u64 heap_flags,
> +					  struct obj_cgroup *objcg)

FWIW, for the TEE heap change:

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com> # For TEE bits

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

