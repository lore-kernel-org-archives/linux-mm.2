Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B76760A2606
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B16hNDKA
Received: by kanga.kvack.org (Postfix)
	id A2B886B05B4; Tue, 22 Dec 2026 15:53:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DB4B6B05B5; Tue, 22 Dec 2026 15:53:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F46B6B05B6; Tue, 22 Dec 2026 15:53:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 57DAA6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:53:15 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2E6E98046E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:53:13 +0000 (UTC)
X-FDA: 85572819066.04.BCA6FAE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8392D4000C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:53:11 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B16hNDKA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797972791;
	b=NoozlTdqeYVP5D6jJDJmqHaW2eZu22VXChLaW47Fl448CEH2usngMiMCebWxlLdTlYiuhG
	DQ6u7v7AoR07eiXq32D1iZgeWz0KuM0ckqCc06omFM+/pQ1cG/2kDGUecGZ3zxpDefuha7
	UcXfzam957W2vX4ET6xE0XnQPwTPyu8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797972791;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ihu1Jw2oKv32Nup7zqjOpGzOT7LXFZdZry3clXgn57g=;
	b=p6Lh8iE4hyq++kPqoIeJBowMRb+cswZB69BgmV6tvxrPwMBu10qCCKSaTQnfZPBKxnjY/v
	z1RIvWmDJERxyWLzz35edt5b3Hs1oLNRDzJ8rHz7KvUiKGW+lmL6uAfTV2KJ2ymkz0Tunj
	2E9vsedn0tFYxx4KZK+pd6d0VyjgD6M=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B16hNDKA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1191406FA;
	Tue, 22 Dec 2026 20:53:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698EF1F000D9;
	Tue, 22 Dec 2026 20:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972790;
	bh=Ihu1Jw2oKv32Nup7zqjOpGzOT7LXFZdZry3clXgn57g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=B16hNDKAeYAK15drQJgzliP7MuqkS1dijhbyipoO4/0gAJrPXYp40rr7dFFoArKL3
	 ksau8/80ZZkvrOAnjoNYtecnRBUrFRyYg1h73B0PQ8rVGG0MMzHrLEr7ai4wiwYK43
	 7QMU9aGcnv6frlE4wuxJSzNZqwtI/z91BL19Lo/dzv8af0Kqb2PTRnhA7u6VfLLzik
	 jgRfVLSHInlx0qOV4yhdox4v4B7bqSWYNY5NLJrhukcfh0WOjpNj7qQky6i094PpYo
	 oLfIN7i1SiBr/vsFH8xwCbNWq+B/AiiZYh/xaUUuTRum2EOoxoSMufUo+OC2NC8Oh9
	 Jdeozl8voU7bQ==
Date: Tue, 22 Dec 2026 10:53:09 -1000
Message-ID: <fb5cce0d8e3aa81c848cf6646acb6322@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, Christian Brauner <brauner@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own cgroup membership
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3aa1tyf3xiqae5z6ifkne6yijr95nnso
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8392D4000C
X-HE-Tag: 1797972791-812011
X-HE-Meta: U2FsdGVkX18OlNEYaAJKA9ZnOb2W71tbnZMBHA718DftGjOBNwFMpv0SEvwa3sXFTmGfwCXXWd78XGq6GrUzDj345fMoWhMJq4rGKHyP8vFEtjauDw7sOB8W2eVB9kRt4RJ9Tm1ohb1E/zX8Up8MnYdoXCzna2/NDC7VuusFXDhYCmeHXQmBWr4SU5vTmPJzLq/7SjIbq53IR55rWRaYA/V78NGzxdhom3iCzvNpwiFiN2uhMQIKPNK6Lqj5l84YSMF1GC5g2yth3LHmukgUHMaSfYZBTREmJ8zHV0NVxDw37B+OXAPW2lvoJJk4nU0m7Ogkrtk0N3lFPyGE4yYHg3EWEdnSQOLXa2X44KV8esUmYTztTjXiU0lt1ziSDSH+hJNgeobNtxq24cRdLC9023nweANzKrD1cRhMh9SUvz9eFd14bUtrQ0fb/JNJ6wJkGDS9BK0v+wPA77UEUmXSRqfVXMsmjSzovVMuzyv4onb+EgLOsdo6EhlhWC35JDq58lBDzvIO7alYZ8yJnmMsVs3CjlY0K7mYd1ZHaXVcJOhMP1v9787qkQDTzVzCgPNTfgGV8Vw6uRWwddGOoB2aVP3hOOXWqRJcqmkt2yVEJk4yILuX56irR1tPZM/crfrBWPjQReSg6s1UW1IYdjIr4GgC3V1Y/gF9kWzZgTrTC8SkDj44YYZEoBjVcmxKLkdZhMpGw8+JNHDzi3jUdM3FFkeaJZiLbiG/X2LQPRIwCDPs//VHvXPevwMusiX5TpgPLY9D4vQWvk51K/Ofec/GtkCeJDCYR6y+o785Q+9EBqgtNWPiATYWgJv1lzP3djPDkuW4nJXOo+H7b99QYu9SgHib1EF6y1abSNiO+a9A/isHz/tZD3RLtvBZC5JWVjq8rATHO2byytd5Wy0AAegYaysFEJ1afNQ3wvPNXvhcgPDTobcgqPCdIM32jC7uG90/IHDSlhGvZ/2e+bV/9mf
 HO7Boihw
 wTjWh6u/Va/CipvPG3sAjANFO5c8CNva+xa2NDw17TMtTlANLmdmzHpsX2dkTmPioyMPFLYPzu+SHj0PBuFeeFFucWzD0Qz0EwtrIZh3xWAynqCri9l3BAoluTBucpsE2w/8ucsMpQRU0wLEtgGlFhohskJ/rp7u6/JNOJBTJDvdjBaIMgLIM143336tPV9oUv9y1/ZSCTY2HQB/dpdozU1ZcVkYZGuw5JW/UY2TqatzrJvFlaW6zkRkU1qUgPx5MmnV+Up4K2r9QMXKwWYbAEgfoZRwstX0hj5YCVbBbMpZDO6rwDR8FxRk7AAhEl7EDbmFsx3YxFaICXikpcFHuJD3ypjiPYZW+n88vjNdLsqDxbuhXkqLGMwDqb8fttOdx1OPLyikgD36WsQKV/SV8erpH7SG6QR64+BUGfuQ0rQNvdu5c//O+y+TSuwiikr5EYHJ8R5DXSH9v1HqF+Ofko8NmoAO4XkZ01Bry8Ff6f+o3xmY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

v3 will have the following changes:

- Rebase onto cgroup/for-7.6, which has ff056011e9f7 ("mm: memcontrol:
  don't lose track of exiting OOM victims"), and pass
  CSS_PROC_ITER_WITH_DEAD in mem_cgroup_scan_tasks() so that the scan keeps
  seeing exiting OOM victims (#11).
- Load the pid under RCU in signal_get_leader() (#1).
- Check that the flags argument is a scalar before marking it precise in
  the verifier (#12, Kumar).
- Move cgroup_signal_free() into cgroup.c so that put_css_set_locked() and
  css_set_skip_iters() don't have to be in include/linux/cgroup.h (#8,
  Ridong). The two iterators in cgroup_file_ctx stay separate as the union
  wouldn't save anything material.
- Collect the review tags.

Thanks.

--
tejun

