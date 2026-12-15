Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E866606A327
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvGrNiaT
Received: by kanga.kvack.org (Postfix)
	id DCE826B05D7; Mon, 14 Dec 2026 22:05:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7F346B05D8; Mon, 14 Dec 2026 22:05:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C95016B05D9; Mon, 14 Dec 2026 22:05:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A20FF6B05D7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:05:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2E27AA0636
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:48 +0000 (UTC)
X-FDA: 85544727576.16.ABC3B52
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7A32E8000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:46 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gvGrNiaT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303946;
	b=hxbQTDf7P0lzceAcLCLVZF6XJex8H0b1mphh00t8Nm38ilhs2EeaTUfY8qfjgrj+83Pksh
	ubP/n/798AnQbeG2gmZxOKkseDJm0sxe5FFB3Z8qzS4oMZxsjvvhw60gwu17ZqDmWDp/dN
	g5qpcs1L1TBVTwRCJYopfdEyOAPykwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303946;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J9a10XXhOiEm4rl3WkhyEBb5kcF/k7OCpdPVZg3yOK4=;
	b=fJ4HSJy5C5R94gaiHnizlFMD7vuztr8U0nfjKDeTmljfXS6Z5XlFx5aQ6saats2x12X95D
	qD2xb6/TKrrv2H4JuvNeJRKpqMfl1inbWE0N7UE1Ze+3G9pONctJpPR1Zfiw/PM3jISoMq
	g9E3b0vBRKa6ZcGvEMiMM+fPai04Obo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gvGrNiaT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8C4D451D7;
	Tue, 15 Dec 2026 03:05:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD37D1F0156A;
	Tue, 15 Dec 2026 03:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303945;
	bh=J9a10XXhOiEm4rl3WkhyEBb5kcF/k7OCpdPVZg3yOK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvGrNiaTIbE1WrDs/Qc5amhY+JzDFtvvNIA4/+x9taSvUK6bZIKSUU06z5WKn3KGI
	 qn93bZ7hyy9Oc9kZwtOv3K3T/JW+aRAIaFxgIRSZVg+2ORhQVpv4m3pl4JoEnA0Mog
	 GEfElJjwaMV0DKDoYx5HBth+vhRuwK/nYE1snjWim5+4iYiBr1+wNU/Q5f7Rtc+GYZ
	 +SZbrYGdNpXTaZIrAvAHtsqCbNgE3PdcbQwPDGZ5//yoiVQyr0q3X/jnzhsXFRlbuE
	 pQkgUWS54po3qYQIqnUDjj6S7B6R6Ppi7NYOkpDU81o0M27ud0BF+81nPa+uztSrML
	 lTlHcpLes5ZPA==
Message-ID: <sashiko-outbox-269890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] dax/device: add fallocate() discard support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-7-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-7-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:05:44 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: zm8bsfadsppsn6ctk3j75ydx8955ys96
X-Rspamd-Queue-Id: 7A32E8000F
X-HE-Tag: 1797303946-738888
X-HE-Meta: U2FsdGVkX18eT9HNWWWDtC/xleudU0DxROT5Q3nBOndxe2bvT61a1WMXp6kJrCQTCARjLxshTS1AZxhnTEwpg8EV/H8vRabv9ki2dZZnI5SvMV22tvaRkVleXHeYGtgp6na977+qt4nUAk/WOp4aIsCQQIRBKJT+/LdYYIcuPoEhs0r3Ds5JXv0hvf7263RatAu0zrnuitGUuGjgPLj2yBYIWfCNq8CfMyVp3N38X0K2JQToIUCi/MW5N7pDf+NgRM/C+NVAVK80GOJ9dDtL/k7fEgEFsanziiC9l+a+YkVdTrMaPFPNMF7j6vNDjYfwt1yhIG7z9xFzFLYq5I6ezWNO2xwOVyYL1BBwoBpQUo3vPMdL4DJvveEMtWeTfkUh+S+Ex1HRIqip36VGwKss2BQ9IWzpXmUZjMmA/vFvxEksJzyDFyBJlFIZWGoKBtr3l1pfT/TdIZGwMeyXPeXDzi1QzdIB7Q4v8v3flUo4bm3IjS2YEvWdTEWQh1Z7QlFH8OMOqlHTJ96X79Tghn1blPa6dSnauMUEkvn7fkGjttJQrKiSGuu0rU8Ci1s5gFinAInRnDekvxD5Uui3CWwi/k8d/Y5g8ZlKjBSezC5Ixa8csN/mSAKWMmNcyUYToRjfl5AoiMkAxWkHT8+QhmZ4YBwBQwOZ3M/+Wu6782pezMNZIx3V79Lw1CHIoG2CV4EGwpAm6FUIznwVx6HwtrbdxFCg8JPJM4/D7CvL4pkaYMV6rlS3fEoJkeM7P3gx8ieiPldFrbWQCisZ0qoWPmCYSgVozyet0F7BHXCbfqh6HRXSjaZ9TSHN8oo3VcOep42a2Y3ebX7LkevvLA1yiIO6lCg1rPOo7TbcwOv8RmUnp65972GAyTpOgisC2rRv4/poZaAObZIhaczrh3/03kKZmdEF0Up9zUsk9lp1U0LaHiCvBbN+phSM4zqaKxgLmPsZnJjA5xTfvP6BrST6QC5
 AAugwnvX
 yaw1SUoeWkuPKLUojsTSs9on9MEuKolqlBHCsCumXy3FjNiSwTCa7ogh6ablprwyHpgXDj12+4NPO3Lay8Pm+BJrsqXj6uiJ4g7mJ9OzLiS+phd7tJ6gTX6WnOr3VvHlTv0aoVtfFwHMaVYqB3/NTL7DIje3AGLfFdFnGxdvPXLYojHUDUHEcm/MAUTu8UyzapuTYZW4TY8Jm9QA1DFBhK+0JKNccCPASsRmKTzfSJzuUg06kNZEQt8jZSjMCcKGlQa8V8pngPzczD50UkUjcgWGGtz0EqLUzxTHZ8YJ789HtJSBP47LAzOHBwVELLblTasAXn3wiC8s97q8S+IfQ+ul7yFw22sKpp7w3kVPtaIbFl04SSHsIRGgQfgye0nVYCbx5HMKs2lMWqubrsS5ZWdgQ7/7WtW4+ZAFyr1kHGuLAVuUMVT2gG0k6pH21OVqYFdE2hzZr+wz91UtBYtF5W0gQ4X2xacXszXtfHbe/uOW0eU9T4DpbrLBwTJJ6G/q41AokUmARIYsazhMotkEugqQZc8Y4ahcwk1gTXIiCuqMw3FLtXImZjZrkrS4weytjMnFUx1JoHMDF0oYtB+iFARyS3Rq7AuJsmCTmHcF5kibPLSB8LWXUDxvFFEeaWRkmqqsKo3ZyjO9AV8dsHmTvHBOQKaTyeHZFMv6ZXeqKve/1eiJWrsP9sy+CYX9TmK0Y3+QI9P7lRedU9+wIDy2N9aBSeYBX4yTzlbmujhyE/s9B22Y3nUsUi119xLWdZ3Ucc8hr2AMc+JAVbALzv2CZqwLB09HP/bsloXGQoXggVhB174n8yhos2LiZHsPfDjotJZH4UwYV+jnRMVewyx0clQT+zLxMU3E6eWiq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dax/device: dax_fallocate() holds global dax_srcu across host
  discard RPC
- [Medium] dax/device: dax_fallocate() takes discard_rwsem before
  bounds/alignment checks
--

commit 1559388a1e5bb59ffccf244f90123242e9f432dd
Author: Sourav Panda <souravpanda@google.com>

dax/device: add fallocate() discard support

This commit adds FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE support to
device-dax via ->fallocate(), exposing discard_granularity in sysfs and
forwarding discards to the region provider.

> diff --git a/drivers/dax/device.c b/drivers/dax/device.c
> index 9c956085d9122..9bc96b842c0d6 100644
> --- a/drivers/dax/device.c
> +++ b/drivers/dax/device.c

[ ... ]

> +static long dax_fallocate(struct file *filp, int mode, loff_t offset,
> +			  loff_t len)
> +{
> +	struct dev_dax *dev_dax =3D filp->private_data;
> +	u64 gran =3D dev_dax->discard_granularity;
> +	u64 start =3D offset, end =3D start + len;
> +	u64 unmap_start, unmap_end;
> +	int rc, id;
> +
> +	if (mode !=3D (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) || !gran)
> +		return -EOPNOTSUPP;
> +	/*
> +	 * vfs_fallocate() has rejected negative and overflowing ranges.  Check
> +	 * the alignment before taking discard_rwsem for write, which stalls
> +	 * page faults and can wait for an RCU grace period: a page-sized
> +	 * MADV_REMOVE should not cost that.
> +	 */
> +	if (!IS_ALIGNED(start | end, gran))
> +		return -EINVAL;
> +
> +	percpu_down_write(&dev_dax->discard_rwsem);
> +	id =3D dax_read_lock();
> +	if (!dev_dax_discard_allowed(dev_dax)) {
> +		rc =3D -ENODEV;
> +	} else if (end > dev_dax_bytes(dev_dax)) {
> +		rc =3D -EINVAL;
> +	} else {
> +		/* Zap whole entries; they fault back in at dev_dax->align */
> +		unmap_start =3D round_down(start, dev_dax->align);
> +		unmap_end =3D round_up(end, dev_dax->align);
> +		unmap_mapping_range(filp->f_mapping, unmap_start,
> +				    unmap_end - unmap_start, 1);

[Severity: Medium]
Does dax_fallocate() need to take discard_rwsem for write before checking
device liveness and bounds?  An aligned out-of-bounds or post-unbind call
still runs synchronize_rcu() and stalls concurrent faults before returning
-EINVAL or -ENODEV; pre-checking under dax_read_lock() would avoid this.

Similarly, unmap_mapping_range() runs before dax_discard_range() checks
physical sub-range alignment and coverage, causing unnecessary page table
zaps and TLB shootdowns on invalid requests.

Holding the device-wide discard_rwsem for write across dax_range_busy()
and blocking discard RPCs also freezes dev_dax_huge_fault() on unrelated
offsets, while periodic discards keep rcu_sync_is_idle() false and demote
concurrent faults off the per-CPU fast path.

> +		rc =3D dax_discard_range(dev_dax, start, end, gran);
> +	}
> +	dax_read_unlock(id);
> +	percpu_up_write(&dev_dax->discard_rwsem);

[Severity: Medium]
Can holding the global dax_srcu read lock across dax_discard_range() stall
unrelated DAX devices system-wide?  For virtio-pmem, dax_pmem_discard() ->
nvdimm_discard() -> virtio_pmem_discard() -> virtio_pmem_submit() sleeps
uninterruptibly waiting for host discard completion under vpmem->flush_lock.

While dax_srcu is held, any kill_dax() anywhere in the kernel blocks in
synchronize_srcu(&dax_srcu), stalling unrelated lifecycle operations such as
__devm_create_dev_dax() and unregister_dev_dax() (which also hold
dax_region_rwsem for write).

In addition, dax_range_busy() scans every folio in the user-supplied range
without checking fatal_signal_pending(current), leaving callers unkillable
during large scans as well as during blocking host RPCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D6

