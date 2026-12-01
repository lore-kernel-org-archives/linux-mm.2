Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8200606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=BW2f/lmj
Received: by kanga.kvack.org (Postfix)
	id 3FE316B05CD; Tue,  1 Dec 2026 09:35:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ADF86B05D3; Tue,  1 Dec 2026 09:35:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 228886B05CD; Tue,  1 Dec 2026 09:35:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8DC7A6B05CD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D63F6160ED4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:39 +0000 (UTC)
X-FDA: 85495662798.25.59FC5C8
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf15.hostedemail.com (Postfix) with ESMTP id D20C3A000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:37 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b="BW2f/lmj";
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf15.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135738;
	b=hKHU11op0/gnOF7RUUS/xUWEA33SkwdvMYVPto43PGX9Rfojl3cxQ+dUpGqA9/iqoywB3l
	XAVtpbrko6h9Hg0UPEgT/LiPNXRSX6CjRk35PTE959btCznSlTjf3zGCxqco78vFn/jCfW
	AUpibtTLAqjg7r6XkgqZQmkqSxA9Z04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135738;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hj4CQjF2cso/I+o+k8X4s4M+/s8ZvWY45kA7O+LGN/g=;
	b=Z+HPdAY4pRKW4slmYZDBSivWNgZbHCduxsVGttkgRIMq2RwlesqswHoyaYRwbdEWzc7tgP
	YtZQtYs9MfGeUCUrutaAxiCVY6wuiiei6J+jjCQAvlTnz13qs6sVkZ/rbFap7FADcm0eR8
	KeUzfWxcW4PRUM7DpjSpGT0Uej5uHrY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b="BW2f/lmj";
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf15.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=Hj4CQjF2cso/I+o+k8X4s4M+/s8ZvWY45kA7O+LGN/g=; t=1796135737; x=2111495737; 
	b=BW2f/lmjodQ05JIlbXG7iVtcIjYHP0cSOLQ+cwf4P66UZJWhLxUnzYQ5Nk9omfs3eD7qZNhFlRk
	ZW8S/oY2y3MA3Lqy3F6Rky9pyoDzLcckrBs4LeJmhI+b+hGNBK6zLePL8zmDQy1evXrA6cHRxfVv4
	T9YTY3Mlq+i55LnjFSJbcMpXDC9yir1hXCdRUbbAXSFx4EQsUlBo+o4RywdDRYvDbVr2mjZGwLzK6
	TzLGt72xae1H2YWEKNLd34UxVu2hacbpMMvUU0qScDjXBdCNVJT6gdZHMzmTlFit4m1eXLnId7cqz
	UQdgQFvdwbgyg7oJRJDwehd3FlPQW7DKKiNQ==;
Received: from [177.172.123.95] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1xYOxB-00000000gxm-15tC;
	Tue, 01 Dec 2026 15:35:33 +0100
Message-ID: <49f0b3f9-be98-4cf5-807a-2025ef03c199@igalia.com>
Date: Tue, 1 Dec 2026 11:35:41 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] Documentation: tmpfs: document casefold option
 constraints
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-mm@kvack.org, david@kernel.org, akpm@linux-foundation.org,
 baolin.wang@linux.alibaba.com, krisman@suse.de,
 linux-fsdevel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>,
 hughd@google.com, Christian Brauner <brauner@kernel.org>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
 <20261123051629.2547645-3-cui.tao@linux.dev>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <20261123051629.2547645-3-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: e4p7rq5fkbx79rt5ae9sna39fzjcmm6d
X-Rspamd-Queue-Id: D20C3A000B
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796135737-34957
X-HE-Meta: U2FsdGVkX19MZIQb60CvrAdqvEvYct4TYzhbctI0CAJ54rpaDhXTrXJOP25atkOqbUXExZ9jvvbuRTOy4ZPzzy7UAA6R4URWulnewkMOTYjur8LgvSZfea5dPY3b7diJX2xlTep8xqpjov2HCsQ1QaEpgXVFE+6txIgtM6jhg+0wonJs6a+XsAhHUfsCgg2UTu1LMsar+Aq4DEjugve+uKov7L4XvCpoQKLhE++hdYKmaptgTGwDMYh5Km9SdaT9a+LBT/9IWDTCqtb9culzvkULUDQRwEY7upKjgs9SLYcnE5t1k5C4IGBTcnGSNoM+XmyfzaRwcDf4AImccmskYbHvbBr5kiG1Y/oL5D7A6HjB6diuj4BrZbxI2eUIv1wamrvZenynUAnfNYpF/3OhuIdflIrbklS286M4YIQOEJ6J/Ew+LyOKAfmgzF4gmh1aRTBVLVuPGBFqMw9Yk6h3Z4c5NRL6jI8jfCCcPSfZrvYloYYqX0fUWe7ELKd8LZl8UM25xjY2NlcAsc4bPufb/5i6DtRmSvdfpRfFAyeYrf5juU3ExCQC/qJPI80jgguQObSob3bcO9WNREbtYaza739VkftO58sGo/0ps+4tnivnNhxCcxarKvA7T02iXv6W0IfLfpgGS324frK2lx02cq3WVTKSj6rp98cmwDo1ZDILrMumTXEO+jnLxCgVZAUc0TwgklLe8bnMjYGIohM2Y8L8BBBUTGKXqYgQK3J19JzdbmJVBQJEEePHhIdW6c76FygqDQyrFBI+t196OrgroNeJtVMtA2hwW6s00K7blXSZDOZ8aKOJi/byltdS5LH8BTbMPdPkAUv9Rx3sUiXUShtRktf3XlSyYUIGuzyR+tOvwCHYcae3zTOhs4cBiyZVTV1oEfRgTFhkcKH2mDL3rtN4VzSRLDvxsFYjTHN6rEoo/z5f7bsVStk6t46wn5EuWAOJwxowo7X8rvQA8s0
 SZyd3jay
 CBW2iMvljrsrOuwIifINdvBP3E8v19rRtCIL7B3R2EZUhaT0oUOt7DpOWvrjnF+TkpBKL8ZCI08BxtGjg76ohCeTd2K4cRHT4gdiQo4BrifG0eNIQ1tlwY2pxIVMVEgzUf7aS6Z5+7RkCYYDrnsUjlywECFk8Wj9B4fkKnftmiY9r8WITCcZrvnpn3RQU70guwhv6uHespUxJweY3Wq0S2BRIBtemHAPCg8m3pTI6VC2ZlekLji7/lXkRC03sn/eWqo/v/cOHePDjtkeOttgaUmYGQv9PltLo29gV5EeaTdTV7JpwQPIgx0IaXrv7ZiSLpAapHW94AjlYn4t0fUIVfsofxCI5Xvjvo9J7x0Pw1PBcLkJ7uzaDBfwXYuk8iZOZARzSvg/n4MrJDeXZuR1RErmvdfusM8fgXhX0FTtkRv36LKYJmd7SBL58daRyZvty6jKuvTFSx0LhhnR69j1n+MwpnqIN97VJleTZ0Yk3Y7ecgQtl4/dWyNMm5ZJNCgwhEPrDVROFerA3JOg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Em 23/11/2026 02:16, Tao Cui escreveu:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> The casefold and strict_encoding options require CONFIG_UNICODE (both
> are refused without it), strict_encoding must be given together with
> casefold, and availability can be probed via
> /sys/fs/tmpfs/features/casefold.  None of this was documented.
> 
> Also disclose that both options only take effect at initial mount and
> are ignored on remount: shmem_reconfigure() never looks at the parsed
> encoding, so e.g. "remount,casefold=utf8-12.1.0" succeeds without
> changing anything, the same way as the mode, uid and gid options.
> 
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Reviewed-by: André Almeida <andrealmeid@igalia.com>

