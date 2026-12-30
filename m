Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0687606A682
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEYTDi9L
Received: by kanga.kvack.org (Postfix)
	id C08736B05BD; Wed, 30 Dec 2026 03:03:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB92D6B05BE; Wed, 30 Dec 2026 03:03:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA8EC6B05BF; Wed, 30 Dec 2026 03:03:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 821926B05BD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:03:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F3742A8960
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:18 +0000 (UTC)
X-FDA: 85599909276.24.BC29B9C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 5AF3180004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:17 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BEYTDi9L;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798617797;
	b=77pUlXPxeZJn2yIh9UzqKrKKux+KSSgpJzxASIJOChnODvz4v9xr1CAyBa/IymRP+8pNll
	WKQxuYcLQtRcezRXRuEn5AapsK5DkZfYGYAVphZbT8Sp9PRCDr0K76SwlewBRPoi6DK6D/
	jlHPHOf357zSDyZQDZqmTL4bU+YSEgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798617797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vzUFuCYtYOZ4/VfWctGR0roT470WcA0ItcIbk7oepQo=;
	b=D2IB0weNc+tKLjzRxL5md2FTWlYlYWrvXqXMzo65EPBpIbOoU2eeF9dBTavseaLKLH9XHg
	b2emAITW94hAcPN82VUTFoAS0UXMjtrN3AiZGT9TO7NApQdlAnfYiDJzXKWf+wRXV3geBI
	g19Ofl0/IcrSoyyid/PP+Dup96TxWs8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BEYTDi9L;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA42640981;
	Wed, 30 Dec 2026 08:03:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92FAF1F008B4;
	Wed, 30 Dec 2026 08:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617796;
	bh=vzUFuCYtYOZ4/VfWctGR0roT470WcA0ItcIbk7oepQo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BEYTDi9LkE/KmjyfJlhXTUCAJbgf/uQigyR4vQAA23DYvqYEgX0LgfLWQzSqPrlng
	 +YOyK1UwPA/2n+TdlPksuu1x5UMYti7RpoxfUmZPn7n8HRHtjb3w0aM7UzTpwG7kkg
	 308UZDXC+Y3YG/yd+wQcvZITIMp0k6LDLyhjfYQ5kjC3FsA0jM7NAVULoeHIlqX7lI
	 0kW+rLEN3CGjDQOKvbK4H+BBI9uVS1Tu5Yf4MzLQgHcLAP8OXdfw6TBDMJKdPrYhT2
	 joyL0lXBiVB9ChfNxfpycqRbjNn92GQp9kt4NpXQWS36v4I3HGEZToXOJA74m5wL+8
	 ThasNMO0Xg/GA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 7/7] x86/boot: reject out-of-range memory regions
 before KASLR alignment
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-8-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-8-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.6504557189644033265.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 5AF3180004
X-Rspamd-Server: rspam03
X-Stat-Signature: sn6f5yw6qqecudk4wfko16udsstraqcn
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798617797-415578
X-HE-Meta: U2FsdGVkX18uKj4vZ++xX8RoDIisIPN7kQq/Eu4L+PLUn2qYvkBRdSxOQ7APUNkfFuFOo91AN2bScDfi8kP8HEUeHqdbF5ag1u7UX9soZV9JuYN7WlJcli+Hh587LZARAaG2IJLSqv3Au+zYn+OtfxDM1rNOE8dtW0vgKyBND5vPLtPIKAhxtq2Q31Kjlmn3OmGM1ZMRTmN8heznJtrIGU9yCcwGGQQKGccfrsNlQQ6ig4HtQ6+mvS7Zzq89UWkU6gGcKKC+NxxQ1ySnap/uDrGp73oqSuxHAHhG6pmI2QSnxukEVvg7QWDuT/d7KTgYGuDpiRW1G2FzPr6bYHdRf9X+QMXs+5MBbFFfoJqkngGF02Zyk+lm03SkNHuSE6QB4AoyKzFCMt5aqrnxnOPfw7NE3NBKk+ZpSOLQ3CBfbDAY7AynQcp2OYflGU4+shOlrlauCW4BzesNc4zTi8HLS/zYkLdF18oJsfLzQZkx6TtQHZig0aXRTOe15jxQuyMPHKsHoI1nUCau+054z6Vsj4a5Mgn71u7i2Rjfr3BI2tKWKmqzZknER7WipjfNzw9FXF/xdaf3RTdNFupNFvmREGAx24fAwIASQgFldR4KieSR1ri9gkYS3XvaJUcbTGV/DNnGih3Ocjoezy7wSF2aJYsTD+fNQp+qUH5kg4CdyQ5RO7yIOid2o2kyAppG4VtZlxsTEq+bnQlujf0fIIW4est4sX0ncwNwvodIVs26R39iBwK+Q1hnA7dGBLBbiJ4iLlXsfuwjXWxUG8Wg/Cv7ZSxoXvxZm66aUEdpSsaMRD1rQYsiG6rxKYQyCl5tSPs9hde9syYy+TvxsGRHBhkID1MsbUXF0NZrPMQpmrezytYwXFJshg2R8abwQ31bqHkL/EWNszwLOiNjoR4VUpHMs3TYsb8t7kfCMZryGRH84mVyYLsUJH94/7sfKTkVcFuwlpe6bXKajFbMYhnLa3K
 pIlp0QTd
 nmJU8pEF6rKAT9MvuDarBzqnhTgowUjCEIMo4MnMmUrI8323bXeIUJbIMZ/vQCd2FVm7zIi8nAJnFHqaBDcBEMavJ4GWZlPyN7x/l1bfvn7CBIP7cKGvjUxjUfvywLpPYBKtQwzEu9kNTb6lq8gSS1hu+2ujm4DQ2JPgJi/S+ZNB6BM1Py9SBG6xQEoiTH+PostgchsasjsWj5JJ0KJW/i65V/Yw9FC25EbWj3wXM8qt09efjHO0Oqvtq/6n5DYKZhxbrxpLU+hCzQgPUNOdWP3Fe7MpmFABbLW1YNHyGdSSRbUIsXZoyebASkRbTCJpG/6uJwxUiSsE3e0LiY1lkUwbk13OBPfp7eHsZ1b7q2Bgwc9IY/QkV7W4FsYNXJxLxzWJmHWDyhid0jR14Vay4vV3CbqMglyJdLA+zv7MIr6UGzuhD5GntvUyUZWXD4EbRgz+3hOCplucKxgz22QWq61HJAvHQM/JUGxYq0S5G2yfyg7VBos6O3xTeyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

> The x86 decompressor clips the end of each memory region to mem_limit
> but aligns the start before checking whether the region is empty. If
> the start is close to U64_MAX, ALIGN() can wrap it to zero. Physical
> KASLR can then select a slot outside the supplied region and overwrite
> memory that was never available for kernel placement.
> 
> Reject an empty range before rounding up the start. Check on every
> iteration because skipping an overlap can also advance the start past
> the clipped end. Keep the check after alignment as rounding up can
> still move an otherwise valid start past the end.
> 
> Fixes: bf457be1548e ("x86/kaslr: Drop some redundant checks from __process_mem_region()")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  arch/x86/boot/compressed/kaslr.c | 4 ++++
>  1 file changed, 4 insertions(+)

This is x86 material.

-- 
Sincerely yours,
Mike.


