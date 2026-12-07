Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34292606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAnjIaqh
Received: by kanga.kvack.org (Postfix)
	id 319DF6B05B3; Mon,  7 Dec 2026 08:53:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F1136B05B7; Mon,  7 Dec 2026 08:53:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 207B46B05BC; Mon,  7 Dec 2026 08:53:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E6BF86B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:53:22 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EB00C1C4466
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:53:20 +0000 (UTC)
X-FDA: 85517328960.06.6689422
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2522D140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:53:19 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAnjIaqh;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796651599;
	b=CwfGqyBYhXbFcTcwPrquioat562h3hxq5ZiQRfuDrN2oSn8ftElF/2nfSZQQnOicrDBngI
	rkBBeAYgGgoFSGSl+MSM6q6/Q6gBoZll1uP20L4upOYtVh/KLglWlmS9ZZMK3yG0ZYTKnG
	dCFLlXvO2UEkfC75D0bvtBYRLp0rSlE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796651599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l/wKoukGMcLHbi20OPXnwziNAxfwszlCtyt5GQSq7f4=;
	b=hqKxju7l+RUSCQPQzQgWvsPgGopfx88A/160BbIutds/WyCbPly3+u13sWXh7DGBoqfYJO
	3BUR5axZh24ZYefcUDGDZZyf3ppvNJc4VIoKLOUzik/Vis/vx2LY+x8HWU3uIiAwklC9DE
	1iZfbxqW8f5PTmUqjqeZs2Rd9ASulAc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAnjIaqh;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5AF51448CB;
	Mon,  7 Dec 2026 13:53:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 579701F0093B;
	Mon,  7 Dec 2026 13:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651598;
	bh=l/wKoukGMcLHbi20OPXnwziNAxfwszlCtyt5GQSq7f4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oAnjIaqhV5Ish41hrtYZbux0KrjbAeH+a2L080nFWRSwAtjun8lh3TRZrJuFrtABJ
	 AGmL7D8eDsmhrpcO2k//8Q4RO3JzpVu5c/I8Hhp8SHIaG5VIX7SJ1QFBnYUl437Xu+
	 CRQblzIadyOnD6HxB4HW86eTElWUwVcpjT+Cw2WBJJgn4TMuw5m1dOkiOV8IkhP+Ub
	 fOCPl14HkWvLzhpZ5RCWa6oGjPyH2njult4l1mVxrc/yCJg3w6mb99jW5EAVejD4mK
	 rbZ6EOvbPHsaQc7SkpVD6z3+Y1c9DCS8jC0PmLrGEVISJLc5zpIQrSLQ3G24ffbEMt
	 FDJhAmjxfJi1A==
Message-ID: <5f60b169-8b61-40b8-8890-0e6210235525@kernel.org>
Date: Mon, 7 Dec 2026 14:53:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: drop oom label in do_anonymous_page
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, kernel-dev@igalia.com
References: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: q68s3csxoj9ym1m8p3zbg7h4pjts3q4r
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2522D140006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796651599-569861
X-HE-Meta: U2FsdGVkX1/JP7PNL7uUlCQ+FzGFgeE3oNIzHDO/+2XOFgQxsdPJ8VXmsnAVk8lAmrNJblzSZtHB9CdRcD0WPu1TwbujdYlwAYgtt1B9oNHOdiPmX8sGFNmEaCLBL1nTuu2XKXIl7HD/qVz93ohzpX78ZgnnFUEHH3Q6z8I3pcszv4Xes+dHwOBRFP9zaDDQp+3lLNInbhvVveuejD/ty2YACClaHJT3LaKVdU7R+R5ZZV+r9JT0EjilkdxAV0ekVAO7Np3x7AYEjvzvFL7Sv0dtO3neawDxz/1zsNJuouLK+FZiAM07U0GKJpgQXDtVVajx/QSau3egwr/GpQuUChmEut9watLzgKPvR4xINL6edpG/t5DdqWHlqQlee5UxnS4L5ZATZu2I8RkasCb4tmvdfeYWNNsG8UIpGnJgkzNEXPmxrIUENQTWkov/Oy8wwDHPv8e+FdoOkZnaTmJ9Ssy50TlmTISp/v2uTyDaZbk0CV/sRj+IiZUqX3NOocj5eXTRwhWZ+xfnARTwHZTodkuJO1oYaxPwMgx8iRF2SjEvCe0FxT70ClHe3WRnyLqdKfHpJeNbhRbsKHYRsei3GESvuoJW2ufvL7sXnspxDNfMNww4I6vYwK0acK6es1q2AOJdhobX9MWAqEM0deAQHSIMc5Zg6ld7LjDsqvqjYOK3C1j/gl91MX/xBmP4aiLTDTAM681dA8eXzx4cMNUfd4CqKVl6DvZvYY4IX6DHxjzW70ejN6sXFXjExWgBY4Ys37qaMSPhq0Ug8mhkR0p4dQWwFZ2eMU9dYuDOEcSQ1sFXp3nKHuV7QqOGudgZs4m9VZTVnKMt+OM+nt5gsHgt6usWxpA1tVeVPqNlFZWKgmOdBfZwgxk4CdOxn9I1JNeoBhd8/eketQwUy5RW8DVYzPfQt6bMhUWLuJ6s2o0kKi7ZmJHspI0NsVYrlxYkpnh6bT4AreE9K6D9ZWh1YV2
 5Oj4g/VD
 1z6YYhJzuF4jc0g574FneFODA8Ya31IOJqkQ2b1v5q6pMahT8kdwW2Nwqb2eakBDf/ORbKrhGRw1d5zkbBa0cywIwkSrJoP7Wlze15+VFrGBxDJVuOSHGoMsBhoorDH0jWz45XLS3EiCLVPHkLcYEqs2PM2LENjQRunqZxPdrTLtBIxfciDl1VEbkLhWUAYkXlzreOoZxVbA6jzd3IP6Gp7ub75wkjFWS/GCiowv/LZ0LYbvfnGkvJ6BBse5ia4Mposhndfiawfto09AYeNd9OY8lgxaKUUqnD6VIaEUw0aVxc8WAsj2MlagCXNsb7fErzbYFFoZBJsKhK1f9b2NdyYJr0ZoWws3g4qenxR++cS0koNWLOeN7yLLjsXIQkPwz+mtktrcmKTCFUefKuM9K6TRz6rTk2/29DAW68mXRA+L2ZEjQwY5UdL6eN7kveRLSHvHQJDqpIdQRnqsNi+g5hICtgfixAXR/cn1RE/PsFtWZzsXZvUb5lsXK7mTWLsgK+8qmjHSu06MlzYd1B/Pf2czla3T4aR4XpnvhMcezz/AaKgkhLT2qUt6rEZwBUTULqVw0X8EDre8nPwfFFmzmhE5Olq9MFhVjGeESsnp3aDQCWfs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 11:31, Thadeu Lima de Souza Cascardo wrote:
> Commit 085ff35e7636 ("mm: memory: move mem_cgroup_charge() into
> alloc_anon_folio()") dropped the preceding oom_free_page label, so there
> is nothing that continues into the oom label anymore.
> 
> Commit a373baed5a9d ("mm: delay the check for a NULL anon_vma") dropped
> the other user of the oom label.
> 
> So simply return VM_FAULT_OOM directly, instead of jumping to a label to
> do it.
> 
> No functional change intended, disassembled code is the same.
> 
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

Picking this shortly

-- 
Cheers,

David

