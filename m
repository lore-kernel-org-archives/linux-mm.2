Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52186606A333
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mNSWfCD0
Received: by kanga.kvack.org (Postfix)
	id 7D4BA6B05E4; Thu,  3 Dec 2026 06:45:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AB2D6B05E5; Thu,  3 Dec 2026 06:45:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E9006B05E6; Thu,  3 Dec 2026 06:45:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0EE5B6B05E4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:45:19 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0B550140656
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:18 +0000 (UTC)
X-FDA: 85502491116.18.6A01A92
Received: from mta1.migadu.com (out-15.mta1.migadu.com [95.215.58.15])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4A896140012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:14 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mNSWfCD0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.15 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298316;
	b=dGoNgVowVSM/qSv7PpBANgLAOcgNhDPjQuPT7e3L6Rpj7BAvfpXzK0n3tyIAmwE4vfmVjk
	qQHURYoe4zcwlt4ly9lG6TXsu0tSvptDKClP/yJXwcaKW7aD5TT+EroeJWtHYRbyY1UnUG
	fdvjSX2dXAp+SUANCBX7yv+VzM3E/MQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dnx6jUOTMRWu8VZCKGYeBLbjc17IEL0wPzThIvkj+M4=;
	b=zvZ0476dXZ37SNIYaJjf5x+0nTP9JM7XsfuGuky2UWnxfF7J7mkeS31AQL8gyhxd0/tfKC
	a7dO4XLepA1FLVKNdr8JfBZFlNZG7hJ/O/eKj/XxnDUPL5plbKbww1ZC/99ABF7fZT8Acu
	NaAChrXXFV3ZmVYpLYiy0/7bKtBYeh0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mNSWfCD0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.15 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4vPvAoB5PpByLr+l6ZqOLUtsx7dViW1nVWFz6y/tzHw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796298311; v=1; x=1796903111;
 b=mNSWfCD0AKqQOOVrCFR5iBvF+mzKDq0csJ9EZyUDdpfVa2OagED1gl/1SkRannVX6I4lRRhD
 clUxfuGmk17tO6e+RdapOEXeOWHfnBg+G/85g34dED/fFkLxJf0ExRY6q+NP/Sfi8jz4sx+Ra2b
 gNEH/5Gt7ZTT+0eI4zpJHDuo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 95852f3273da7d4a;
	Thu, 03 Dec 2026 11:45:09 +0000
X-Mizu-Trace-ID: 95852f3273da7d4a
X-Migadu-Flow: FLOW_OUT
Message-ID: <6b3e8e40-0ba0-484c-808a-d7b4c23335ad@linux.dev>
Date: Thu, 3 Dec 2026 19:45:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
 Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, linux-mm@kvack.org,
 akpm@linux-foundation.org, cuitao@kylinos.cn
Subject: Re: [PATCH v2] vhost: account the per-device kernel allocations to
 memcg
To: Stefano Garzarella <sgarzare@redhat.com>
References: <20261120054517.526275-1-cui.tao@linux.dev>
 <aw6nar3Mkcnce6rj@sgarzare-redhat>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <aw6nar3Mkcnce6rj@sgarzare-redhat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 4A896140012
X-Stat-Signature: xodae9rh5jhyta7hk8trnnqc53kdkasf
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796298314-67574
X-HE-Meta: U2FsdGVkX180MsBZJfN1Ta1TPSka/fAqmnbXAzkFxVl/2FLmXRqV4LX1edjQ0s4ERcaW9E6EwzaRWCI7dkMQusNxLZ3srtg+gcClnPxjoEPZcqA07rxedYYf4Z2Agc+cpH0PunzHCwF3zRzXKSQDKmdsxGjoRsL1sFaLF0pOZm3CysMkMtLgRoVoQ8uFCLgzEvo4+5lR5qMvfQYac2iyqOV0Kc4kj0t7DIEyL1MrCs9UsTd9XsHmsauFTAQLR2gMtZwhJG1Y79rSdaQmtqkPDnXG3BPSidUpxT0GMxlDqPgSb5ZBNb9hPGXnUuoJDpAWK90oSFQh5pwbrFhfjX+cPMf56etQe0otHF8uT4R9HqZXP/OcuBsvjf24Tl6tKDWWEREWSEjuimO68KcieDpFPetxsjA0s24U/NdJ+nz6KDFiiT9k0yNnig536265HiNbonHrnkxWCKamdxdblBUXMADaY5EDAZjHOafxzn/Y2rLXbI6fg9fNsKhA9KlEfI7YwGN3cOEcs6z/tO0Mi123Jn3zXUaQO7fhsUy7Q2NoLAjGS3PRbEAlCwtv+OrWCZgLRxZ/Je4a/PIYjJ+onEKvcEcw8PRuXxWeCxY0CMIPFk/n2UDPxVTYkKZq22W52Z6oxMWvtuAVHxSJjY+ijiM28LDHKaSd5Pe9j0P6ozKzVRY7dhtjY01t7kS5o0Pb1TLawUQFmexdMmtPNopWhjJOxJTkC7uZrKxdEoWw6ZkvDkmcE9OcE4kJ5qqwCgQg26qZLqJf1YARenHRlsbnQoo8W2Ams1C0Oxxlul9c1IpJDOzsmxdik/cjhgR9DXF9Gf75V8GdTo1z7x7r+46FPOWzroahM3W7E5YXgxflnfJ85nZ6bgnv7M+qjrXBPH4tFEycd+0cJG3QXIiIr45/YNQoxk9gggElHk3BoBnp7AelDSp2lT/YXjbfnIQhOnvpI5URJhK25JGvV4Wjf381jJf
 j9tlxM8f
 nWoxCZdsRAOpkTi2xGfKSZuf6TJfbAo4Hg0yhFucWEEOdu64U8YY5cWWq8A4qmubUWxPTM32tZmTA2NE6ncV1ddMqbPrel1metMptecsvWlhZBRlXSAQnE1tikg6mRTiBm6mvEYD36se1rdY83da2q19ixlgkcfukL9J9H90EIM3xTWq6o2VNVpRCmuYmkLYz93d7vjLH90vM7YFbq0him61D0DuUXfSgsGbLa1A3OEyk5BdGPVHNQ3VS/jBdLOTwEDNBJzZ/qL9EnenPjhV9rK1oLAkH3opYtkgvboZuJOioAiVCuT2Ll5SANs0bMY4q477HKaWcerbctNPEhOJuQbN5eDL+jIr8kpRbLzgzk9924Lpf9KhFccFSQHBHvNowXs04m98bXwRh3P4ChSe+jXmgqy8QfUyVRZCft2ZFtCIxOKbFbCii33wiGD1mjLRCb6iSF13YN9bq0mCO9ueXVe9qLXHACatH5x6hR16THF8QIJstXbgXnVWCKj0TGrv3Z5KI84XMtrJ8axpoTXhfO5G8H3i+bsVtPMNeFWC+t40zr4bxAQvCkmphew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Stefano,

在 2026/12/1 18:56, Stefano Garzarella 写道:
> On Fri, Nov 20, 2026 at 01:45:17PM +0800, Tao Cui wrote:
>> From: Tao Cui <cuitao@kylinos.cn>
>>
>> Everything except the worker struct is allocated with plain GFP_KERNEL:
>> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table at
>> VHOST_SET_MEM_TABLE whose size follows the user supplied region count,
>> the pending message nodes, and the vhost_net/vhost_vsock device structs
>> with their fallback to vmalloc.  The worker has been accounted since the
>> vhost_task conversion.
>>
>> A container that can open /dev/vhost-net or /dev/vhost-vsock, which
> 
> Why not including also vhost-scsi and vhost-vdpa in this patch/series?
> 
Oversight on my part, no deeper reason: I did net and vsock first and
never went back over the rest of drivers/vhost.  v3, following on the
v2 thread, extends the accounting to both: device and vq structures,
the scsi command pools and tag bitmaps, the target array set at
endpoint, and the vdpa address spaces, mapping file and config read
buffers.

Thanks,
Tao

> Thanks,
> Stefano
> 
>> device plugins hand out with passthrough, holds roughly 150KB of
>> resident kernel memory per device after SET_OWNER.  Charge the rest the
>> same way the worker already is.
>>
>> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
>> ---
>> Changes in v2:
>> - rebased on next-20261118, where the vq->nheads allocation now uses
>>   kmalloc_objs(); the flag addition follows the new form.  No
>>   functional change.  Carries Michael's Acked-by from v1.
>> Link to v1: https://lore.kernel.org/r/20261106131829.3228926-4-cui.tao@linux.dev
>>
>>  drivers/vhost/net.c   | 14 ++++++++------
>>  drivers/vhost/vhost.c | 17 +++++++++++------
>>  drivers/vhost/vsock.c |  5 +++--
>>  3 files changed, 22 insertions(+), 14 deletions(-)
>>
>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>> index 435d8ed3851f..390858056d20 100644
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
>> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>> index dc973287567c..e8f9dce52aa7 100644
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
>> @@ -3407,7 +3412,7 @@ EXPORT_SYMBOL_GPL(vhost_disable_notify);
>>  struct vhost_msg_node *vhost_new_msg(struct vhost_virtqueue *vq, int type)
>>  {
>>  	/* Make sure all padding within the structure is initialized. */
>> -	struct vhost_msg_node *node = kzalloc_obj(*node);
>> +	struct vhost_msg_node *node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
>>  	if (!node)
>>  		return NULL;
>>  
>> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>> index 88a310390eb0..2fa205967f8a 100644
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
>> -- 
>> 2.53.0
>>


