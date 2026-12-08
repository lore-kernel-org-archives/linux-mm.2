Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4479606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dUL+hfjc
Received: by kanga.kvack.org (Postfix)
	id C2E476B05B8; Tue,  8 Dec 2026 08:09:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C061B6B05B9; Tue,  8 Dec 2026 08:09:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B43406B05BA; Tue,  8 Dec 2026 08:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 92AF66B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:09:45 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9012B1202F7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:09:44 +0000 (UTC)
X-FDA: 85520847888.03.5005009
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5E4A714000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:09:42 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dUL+hfjc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.175 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796735382;
	b=VgVSvCa4YxLljBIUGoqsAtYAys0y/Lo4F0E9Hwu1EBQ9kmgGZ68/OfLxTKls1w4YhbyWlB
	rXeK5r+8EVa9YBRzL3ChLFjV4Uoi9goitV5EzTzuKLO7C36TH1Z/XI6XvK190c3he/l7/f
	r58KmGzyTmzAkgmBKxjrh/X7APV99lI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796735382;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Y5y+hkMTJUPyYytrWsERPM+WqDlwt/4II9Sg23RDgY=;
	b=lc1exdSL+T8dIhSPbo3XEpsWNK1CxefwpBQlXwz5W3qBLoRCjLlciKJv1k9IucbBh9a6/G
	hjTTy3ku02gdIxeOB6s7Lm+rjRpEgUPWA/LgMBrgZ/el+R++/LuMnUBLNqnvuNcCom+Ms3
	wjT+8BDmau5nba9wwec3VVvEpmw6AVM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dUL+hfjc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of cui.tao@linux.dev designates 95.215.58.175 as permitted sender) smtp.mailfrom=cui.tao@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YI3Sjd9aY6Hrq/i2r/dXWFrf6/TK0UlvD2G3obEztIQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796735380; v=1; x=1797340180;
 b=dUL+hfjcamMjXANYS3i5juvL1HtskhGSInMbE3b3Q5rIzvWtmXZuIxy5Ipc/9tBOVj8lKJLn
 2slCf5g+8VSTcAd5LSlm9SAH7V1cMbcNBs51uGISts5gAHI3U+kvxNOr7qBGWUgoFxvCizeA0sH
 UvlPDMrGxRyFNVMzJ/PJWL0o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d0c1ab26e4f75b21;
	Tue, 08 Dec 2026 13:09:40 +0000
X-Mizu-Trace-ID: d0c1ab26e4f75b21
X-Migadu-Flow: FLOW_OUT
Message-ID: <ad84020b-eb2c-4707-ad3f-264e1fe1d27c@linux.dev>
Date: Tue, 8 Dec 2026 21:09:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>, virtualization@lists.linux.dev,
 kvm@vger.kernel.org, linux-mm@kvack.org, cuitao@kylinos.cn
Subject: Re: [PATCH v4] vhost: account the per-device kernel allocations to
 memcg
To: Mike Christie <michael.christie@oracle.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
 <20261203124505.2613641-1-cui.tao@linux.dev>
 <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: orzkaojsxwoert5ji3gt5d943qti9iki
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5E4A714000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796735382-398726
X-HE-Meta: U2FsdGVkX1+0vPXK6g8z1D0GkppUK7KeEQPtdBF8qd697LNmqJlAHBrijzZ8u0xdwHBrlN0GvqA6kHUNe0PKyNEBjOX3y4vNQiQfCOBadLhy+l4oT3IsrM9mcJn2ipAEc7hz5YD8oGKQ+g9jow0ROPVLLuXPn6JHKE+WHKCxTFwW++JTr+NI+8vftF7En7+ZK8YW2cuYQesHTbS76WjwC9p+6Zq68jrUTwhOkFkNni0rYxlVRVx/cVgBH5FeyhE0y4k3EhhFntNFGq983iDQm+Ic+p4JiRuwdsRzNAzRGQTanNgSzeXki8ynQYn5AsiQlBrDh6/REr4vLUIZEyIcheim5oTml2EZrxZRnXIH39MlkR2q0PcYCK0hvb/Z4zj2s8/u7BeAtzpH8WQR9qN9jMJEVGuL8BsI2i8yeoUF6u79wKzVYrb+86jgHX/jUOPklvH3XAz4o0o8ODQ4T3ETZPVahtjqvTEZB2UPu1Y+WpaZhiF/+4nnTjDdjXwzd5Ci5NeHtmuVKHLHQHXdCJuqkaVU+CqiZISlLTbt8AsqCtrDsTgFq1iyJjldYlABZSzuknNLd1KzHHu7OnltvKYMNAJ7tmL+1FTSMEvCnswlM3sbFYz68frO3TJUtjisY33mfdT8/FzR1t/ue8HMBPmhqfZ6XzC7vh8wvWBCmklV69hrUiCX+OvfE2ZiXDazAfS2kcpOxlw7EbmO2IB1KJeskS5EpMUsWG7Vjd+FJVXzBDv+B54Xscb9xPLtSMnV7JLA1+x8ja7OBQ9OvqgGeSqY0STKDyOKxAZgbeaiCj+E29IfvnYTtq4f8aiuHLdad73GpEJmj5h2bMZNK/mi8EVFmjjKz+/uhZS8X6k0LFXgtL9YpaF3xOrPboy1HukNFZzeAcVIurwovUswKrOc5ZVbs8glsgc9U1nIdyswL+92e6z2+KXGW/zJXJsRJxncaQox6Gi3Jn+0+zEgFRyvb/Y
 mzSjHcjH
 IwkCFme3G1VYp6OG0EWakzlKIyAuEF+Z2uSk8RD5FRHW9gSt/ZPjhfT6LOGojdEm6gPU6+srtzY/JWi7uKMEPALxR4THly/Hy/OvLBKbJbYhP5dUiZ0cJAtX6+gtPPt9hRdG/rCJI/IY4+p8dQH7jj3PYedhKrFYJjbZSirQA+cT4X71K95dxwwuq/b5xiWRIjmSRhkh4fiUNuWrGi6T+Az7httB9MX18Y0QQMJTWj67neo1SzEiDMeF8ljGIiYl+BlwPXRQuAxdEYoJ7BRTwWuJlA9Srpw0ny++rFw3H19XtMP+2dtyekJf5E+nuiDlM/aDgclMvU06hRdnsOY0Vhyf/aHOp9vhFzqROCxyPcu/TRMeaO+ZkjXvpn3Q2xSTJAkRNOjZlCNnn248JlTG8drFoKlxwdypP0TMR4NhkipDwirtf78D0eX693qjvDrBseo1PZH9tI8tFT6J2fXvDpAAC7uscq29h2+Tt3k6eSk8c2P079LkQ31O3IQ1RQ+CjUfe7X+g1aNjzODI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Mike,

在 2026/12/4 06:11, Mike Christie 写道:
> On 12/3/26 6:45 AM, Tao Cui wrote:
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
> Why aren't some of the IO path allocations changed? For example for
> vhost-scsi vhost_scsi_copy_iov_to_sgl()'s alloc_page? If that uses
> GFP_KERNEL_ACCOUNT will it be charged to the cgroup the vhost task
> thread is in?

Yes, I think the vhost task is created by the device owner at SET_OWNER and inherits their cgroup, so an ACCOUNT charge from the worker would land in the opener's memcg.

The I/O path allocations I left out on purpose: the copy_iov_to_sgl() bounce pages are transient (freed when the command completes) and they only hold a kernel copy of data that is already accounted on the user side, so charging them would roughly double-count a command's footprint while it is in flight. This patch was really about the buffers that stay behind per device.

Please correct me if I got the reasoning wrong. And if you'd rather see the payload side accounted too, a small follow-up is easy enough.

Thanks,
Tao


