Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71F8A606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 13:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YCmPuwI3
Received: by kanga.kvack.org (Postfix)
	id 56CFA6B05B2; Wed,  9 Dec 2026 08:59:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51D546B05B3; Wed,  9 Dec 2026 08:59:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40C516B05B4; Wed,  9 Dec 2026 08:59:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 102596B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:59:14 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8B28A803FE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:59:13 +0000 (UTC)
X-FDA: 85524601386.14.1232E44
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf17.hostedemail.com (Postfix) with ESMTP id AB0BB4000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:59:11 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=YCmPuwI3;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796824751;
	b=DqKXPOYwDl2zP+tvKoz/FwupubSg7xDyamx1KF8q2fJ5zD5OQ37h80En60EtI78sZ1FoMA
	uKmaCKBkmfl6CVmhQR3j+VxRA0UMMfCO18aS/9YOVrRcnZl0oxzLPbXsy3nYxnd9drLTGm
	WtmoB+qUEYCxsRgXweyMJ8auRi16TYM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796824751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
	b=lI+qu7bhnNltRH0/JunL2AefXCgAK7yswKF+EbzSgFJqC0dW0Dw7f7ri2D753M1xq255Zt
	8jE7xtpjeTq8YGVNKECF+V/NzfJY63i93Nsk2W5Idr3lMdwSFyEpJO865BygI0/k6jtFr1
	VrZ1KfqVRRVf+fKpDSAfc735JrqcJ98=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=YCmPuwI3;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfd7870927so596501b3a.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 05:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796824750; x=1797429550; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
        b=YCmPuwI3EO2kv9kqER+SvNAndBt/h8LSlcoSHlyRR9r52h2WPMWHqfQqun6fEyOG54
         cWXLulgqjeuSvmk5/VTzz8tN5kjiLfSHGCRbDiLN3J+/uk2XH/QZBwbAQTbbYQwyNgxX
         t6Ut3le7zDLLblUOBFar5MfC0PvSfAk5XbI2M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824750; x=1797429550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
        b=DoaXzPfq/h6awzAiuWoAB7wvf0vb6jp1VvuFLDKqpVmQzwoYg20OFrbRdNVBw4Qvs4
         2GJE9uqeUtJ6l4ybGsyoRoQLNR6P0wIus+W62KOo0veh4Arr6fgkfVK7V7p6D0a5WtcS
         GxhN/mWpxGxBVwqpEeAPd4HERsFZjonZJvEL5S8SMVoPnOYUAUSr8BM9aVMBFPVePi6N
         ET98Y9faZJ5LHf8VkAtbMi3awrNTg39xawxQ58lKg1vFiU5adpDjtN4yewtvC51enH7i
         DZrCyDwvjdkrxPMWu+0PikjExEe3m7NKx2dyPYNI39fJPPe18H5lPHasy1IKMkc+Ul4i
         ZL1g==
X-Forwarded-Encrypted: i=1; AL+hErEqXqe18XvhamGUTMcM2KKndCjsHcWf8zbgNh9eLSB9Eu517b7uWsoDUXbx/yLHCRrHT6eP+OVzpw==@kvack.org
X-Gm-Message-State: AB4q+uGZhOBj7wMCvVd9zgjdsubAbV51ikCgjRDV7iR2UqHiggYlhqb+
	01KQJ30uySIHiNHbDOwQzzMzHy50g/kMWhAAbVpxrlQdbzq14OwMF/RnL+WdYBRUAQ==
X-Gm-Gg: AZFdTZc6dZLamS6n5Mi0fui7y4pM8vzcgmPm/0fz5GG6MY44E2imytQAzy+wnTahxbJ
	y5i/HnNFnHrpBRD/oTmXu72i+d3nd+mKjGOTOgplzLmiscrW0zmLj7mDlmDcZql4l0h9pz2IxkH
	nl3crkH+V7KTRH9o2VQvjtwCosuwBEpuJFojineJLklrJ2YPfQlL0IB3j47L/qlQjoZVCVBUd3k
	KX8eDyTvd+UFgCEARZFYoDbehhZJMD+ylAKkhF3rJQ2lsihGYbtI7snDr9Sx+1p0qR61ylbP23c
	OwsXPuO4Q1HjxLYQPNmyvXV6kDWo3uql/6fSOUig4IFs6keIR+35GOFuPXLPPzScJSDeBkp5S7x
	vqfZa0FkW8l7L3ibMa4XenpdSbAlsy/gYXbedVZAJJb1KH13Akv8+PH7TbUW/m+7h1YSwAXu1jR
	ieVOGNL+YaXT5zQ7zvh1FK7h68AU5Lw5dvvoWZPBt6jbymlZJrFSTvjlpTBUIiZhOpZlvhM/1yc
	6KmkUygwtLDTq2jj7UMFX6abiJkvZr+p0XmfeKibdB29LjN97b3eiF2q7aGQTxnJULPb7rhc/QQ
	mZOKmJIAdrumwiTxyR7KCs/xo8ZJckC7YLq8OFACwMcoeO6fSU/aXlR6Yngea0/mQvE=
X-Received: by 2002:a17:90b:2884:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b86f5082b4mr3110552a91.30.1796824750578;
        Wed, 09 Dec 2026 05:59:10 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c26sm16941785ad.13.2026.12.09.05.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:10 -0800 (PST)
Date: Wed, 9 Dec 2026 22:59:00 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axleDobSF8-UO4Ve@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AB0BB4000A
X-Stat-Signature: xy4c3wfphpdymj4gc3wazb8x64pezznp
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796824751-409011
X-HE-Meta: U2FsdGVkX1+hpbn6s8tWFTHD666f2C9KAk1hgxwdVjqQuQJvTZdxmwJ/QTvBaxoFO5CWYDwIsV5YHNlglamHqVGgybk2btsexEKuXinteUKsrueu3+BaI8k5brNb4NMYpK7wYKIhviXwyw8rqc3TxcrqouWgtP/9euKGBTj42PmKRsPSTXITU/tbJWPKvLmoA7yyIgye8KZIvqjWgKE8CkhQEjvYVYEGOwafBfVDSZyEgjVN12rFXoOtPBMWX0pEBn596AGFWPFIeHi2b40UY1LI/U49CN/fH+eCd3U0I1MARwWFiJMeOFEPX8j4yj2ghOYVjUm/kDUM9jCvDg+rZzBtK8sQoHvqCTy6TW6Uv+dVwxQzapGBf8Ues8bX1dJbZ2g3D+lUKnTNoouJxKlQI+xkc+0HyvorngC2CP/y2KLw7iJJc7XVanM3iQ51yroZCBZRT8+vBl7ZHhvazT3s02cYtwytk7jIp8omrjmjtl4EpUT99RWQmidWHhXDtULiTO966SyRMBn0b/fIKghj+Gm15WZWwjQcNzV7siJ/Zj3Vaor3plEDb0zRysIx8uOFje3zce1b9JmkhDfrv7ddu6NoyMhQLnyM7xtFXy3Aa2c/LJ5wKQxYd6XLE5U4ZBpPF5lspPT3afkxjFPB+S0fyxyNnx2z9ataH8kA4dbjYP1p29xTXgj2ZdX0y/qWKXsuxqRl1vE3nq9LVwqzJd/dhvpm4r6Gn2ODhVkV6Ug0O/lM5HuRJnQu+y9dJ0deHjpDqXhSWsqQORKq92bnPLRDVKTYz7KxUjQZ2kj9Q0K2Qq1JT3JDvra3SZ3+eKQ9kAnKYEMraMyispSIVodDqaPcqOnU87H8BYcNdiLaE49fuOZr9aR3JX866PO5Gc7ms3U8hv96TqOirbfqycioBCGTeh5YSSz/jqu2bjQUIYxZ4U3FAIhoGIMOd1kbGZyRO/BkqFo2BPT+WxqDP44GHVf
 64w8oVlT
 1VldEklaNeCHjTNdsj1PK1m8tKDAIiEi2r55OAzL9QUxaFiuQlram39N+NT6Nlqf8xE9W8gnCWbj4J8urjnd7fL9rCwNjXjaWBwtmxfMgr/6pxdw0rB8Ks1JmndR+qL21cSHOuzczRvoHmdI/fgirDKy2ffiWEgBahRqPkk8N16AivuwPf5NY0aBmUJibnPAwX1hi/g4C4+7GFlNU2IRxObn7oQidNtqQ3gnsvwIy0nudMnJxpXp9lrHIlB4/Ct/XqmlmzyFZUQDcfGRJoH8rlIZyx5C1kPa7fF5eFp5n3AVAKXkUpKoX89TZdZbWk2jEBgirHPK06F2WBhvw95q4j96qsoL3sfC1F7J16vycTWAeYRa+4s6q5Xj0cLFUdDKwHIQCfkvzzYoKkZm7W2ylS5zUs8B336vzDpRzX/wbEkSn5nANmc6KaTbdwmZNzEvq8G2YOwb8wduq47oIWW8/TlfxLNddH9kA+UxCg1xpDGgbbch2tVKAiUYsZTQBzRrFrFilQtzRdt+Z3Mr4f5SreU/94gPsbFfan0fvmN8xr91taFTD9DkyjUdpGKFvfYi0IuJ7Ip+fcTig4dgRNinogJbNXUQQvAPtpDSYUyuw41rXOxXXW9jibvJQOlTtBmYgmRqeeicO+wqyvQ/JNxg/OQCQralwPxWKK0pCKOJnNH2JMcKlO0V2r4vNk42ri76W7pK+HWQoCyEFQncA/wrSkFC/S+kghtq3X1VM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As a side note:

On (26/12/09 21:24), Nanzhe Zhao wrote:
[..]
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?
> 
> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?
> 
> [1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@xiaomi.com/

I have never received this email and was not aware of it.

In fact, apparently, SPAM has a ton of emails from you.... gmail
doesn't like your email address, for some reason.  I'm surprised
this email made it through.

