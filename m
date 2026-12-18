Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9E2D606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlAVv2/Q
Received: by kanga.kvack.org (Postfix)
	id A52AD6B05B2; Fri, 18 Dec 2026 06:11:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A038B6B05B3; Fri, 18 Dec 2026 06:11:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 919196B05B5; Fri, 18 Dec 2026 06:11:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 66E576B05B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:11:39 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D1E2A120649
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:11:38 +0000 (UTC)
X-FDA: 85556838276.21.F99F201
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf28.hostedemail.com (Postfix) with ESMTP id E9EDEC000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:11:36 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="YlAVv2/Q";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797592297;
	b=5Ow8BcGs3Fzl+DVKFij9Re8Fyo+CXzYLDmY93xC3J94ZsZPJs2h5OkPAWTSnOV5NTZ5gJ2
	IkizbZssW5vlXpPzoauwU7K/gPTJ1er8mpos+GmyGOTT4x5Qe5g5tAZdWoca+KMC5KVDEK
	kHVgMn4x2aiLSadTJdZvD5UuEiu5tuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797592297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kziilGiHPI+YN2hXTLO7hhDhzFaqRnjqH/FIRM8dupw=;
	b=tjoqecVcboTOtywlcLiIpsWzAPzmUeSjF6A6iI7GQmAi3qCSWxpCSqAmQ8BeyM5pB79P+i
	C05ZhyP+FNb/sAfBEgwx28QFQZTZJuwDpjg5zJLzS2ITfHrcH7fSSVfpvoBRm0ZBqJabur
	R25CyaBQsdMnego7Gi9C20ISYNxEpho=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="YlAVv2/Q";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso960003a91.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592295; x=1798197095; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kziilGiHPI+YN2hXTLO7hhDhzFaqRnjqH/FIRM8dupw=;
        b=YlAVv2/Q0pYPO2kuWFRSlId9dnS3kwgKEGkrPbhyGPJJBM7DBataQUf7ziaCGOI0+Z
         gbvGGNJEzGxg5eBvLvqWZHGFsn8vRXylf4qDgQCoyyh0t0uYWfyogdBLPFRQUgi4eHpZ
         L/4C1MJHrGZ/Jt2AUSqlPAc8ZXeVB87IL1n0UAjSIoCYioGw+bJLKZVVyXJot5HUxdj2
         8yU4/2TlSQYTaMinMcxGGw/ZWsAj4pS5Ghi3NYdbs2LsDVg+5dd5sjDyxUxquuoclGKA
         7K1FbrrRWcN0ykHnqXoMZiVhELgEErKUZL2ij0XsUI0GxbRlBt1u3L9tMYwYQaXIs4cQ
         ykzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592295; x=1798197095;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kziilGiHPI+YN2hXTLO7hhDhzFaqRnjqH/FIRM8dupw=;
        b=kyLPyxlt0aH+oyIxncYV/RynEREDQiIeVKlehSZc8FyiRWr8+gMwTiFX9EQOD67Bff
         vDLwAn5HhV64gZv2RdwRb8ABMHBpziBocLvOBEXOadXhCjDjDnaQP3hKBjpIKcWbhDAp
         NZiNAiBAm1W5vzN97qto2H3pzw5nO7LG7eA8e099qBbL21UBgISD/ZO+bfBLI1r1OUg5
         +1bcTrmxNQjoistw/YON1g/CRL8HBBTiHoOcTbvVZA+2KklR391mOAagRKE90UtcLh+C
         AacJM8VYTdNZN3VBiPoVFW5rudTDZKQEx6vnn/oR3pX3zai4GDgmeeA+AdM+cbYjPxD2
         cN5A==
X-Forwarded-Encrypted: i=1; AL+hErEWUN2AnWfFHS6FttHCt0S8DQN760ZYkdaYXKRvXS5wMC54ITJr4hphkaZF4kqUxCxtIA/blZw6bA==@kvack.org
X-Gm-Message-State: AB4q+uFYj92TThWjIXN2cJd3rrvuKgYBbnvQuGKu377w26icBk25YrWs
	gJaEGOUSNPMnEdl7iInNyIQr5Nb7UgCa83mirbYpeXL0F9CBrMgNcqJh
X-Gm-Gg: AZFdTZd8GUuAf3s2qBzFmqpewV+d/l+4INisgmJs2/pOG/bNiJekE8QiSfnSL4zGtu1
	9YL8Bgjys96xMEIkgAdgUUMZz+Fvs8OLVO0nvQ0h+KMKfECDwwKsAzFr/H+g4BcJsqfEC2XcOZW
	lSS8S2LDx2+WmloHWRw1R9r5Vp1UfM0jlgrY60rLyEygTeN0iHDtJSSAX5RyM5Y24ixVZzkSH1K
	Uuwa7n1WsSHqd9jA40bV6j3gbUq55cv765Homhevmr6KRtNcLK19HqG6Q3FtH0Ptdiy8GlS8WFS
	mOQcM/kqXDC3oXVFDYBQ2KuzPvajRnFOhp3kHIWQFIeIakNJKpt+YAMYylGr+S2A/BS/4u2qXS2
	/qDMfW9fHePzUcr2Nu2j2bNkrKyazANIpnXBYl5wdmjws407/aypc4uqWp/5FqiAtPVhJawVjXg
	wZz5ityns44CrmdFjbr+b4u0L/1Jx1RalubvM5QXkJxvFHFH/Ak3ksX8UmXgtJ8Sac2EUBQcnHd
	SBJn6MPCuJm1uQE27mgztlajmM9UaSRN+aQVoXBgd4TicI3pb+TjkWcbF6bLTmS/CyIxQ4ML76M
	9H7c84qKbTz/+Hgq/T2setSgr2+8FW632aw4Gh5zdzlDXa6eLNPrzGnP6gWyYqz/R9SUkayf/97
	oiRFRa31AhT0wP1TzO7cfAfaVGlPg5LsdUaUhqSFaT+fxXyLtMa92zxxO26ZZ/mQirtMElAVeam
	gqp3ZhA0PtQ0K9qdg=
X-Received: by 2002:a17:90b:17cd:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3b98f685582mr1628949a91.28.1797592295411;
        Fri, 18 Dec 2026 03:11:35 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm3317090a12.25.2026.12.18.03.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:11:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] mm/mglru: skip lru_gen_age_node() during
 boosted reclaim
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 18 Dec 2026 21:17:22 +1100
Message-Id: <179758904263.351640.7755984798697389827.b4-reply@b4>
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Kairui Song <kasong@tencent.com>, wang lian <lianux.mm@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Sashiko <sashiko-bot@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>, Bo Zhang <zhangbo56@xiaomi.com>
In-Reply-To: <20261216084713.3037720-2-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <20261216084713.3037720-2-liuxiang.277@bytedance.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E9EDEC000B
X-Stat-Signature: b9yb6a8ugk1d3bnnc8ngrsdykz38hqgx
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797592296-904736
X-HE-Meta: U2FsdGVkX188q1PBCV9TZSeEmvKnpnuQh5cJPFYvcFzQ49WULXK1+qQwHKEnDxUpaJYkil7VgoZIvYw31B/JiRzJHYElAnT5qDHqg7ixSAJJp8J1o4gwPReaTIfmNgDSi4CWMx3VMLV06Fseiace1AWhGP97TsB6hP3AzquJ/EqJ3UfX6QXAmCPP/NjoL/uAvlQELZPyytW2bRk5BlFA6RJHQCY+NtRTCE9LUBONC69Rbxr0FgdmuRf2scTrUTqmV0nS95isNxc8mqt4ftSwVd/3D9GCckGPgQG+H5nS//VC/ITgRF75rchySlUOYRHV4HfYLdUW8S4Aoiv4VdoL2/VG2zhLbEl1EScfmpHKPYHZzVEZxgKoVbuThJQqtKu4aTF/n0/XZ2LVjnAku+Hq4etm2n87m/sDKfP9Y1A8qShdT4+nwFHqOXsiHPMIimXHzlb2NY67f3svMC/AWCSFwFgv9dnxs4Ut5BLzp+5t+LVqKkGFnAzbaO1Ttv4SwSUMR4zXp+9q+XAiz/hQNo58HCYTq2o5goSSW31QZLkia+WaA9ssFHrDZ7evE4BMMietssZahaY5LW3sLRI5c8VPbwxZleZ8cEe+HdVO9O9WqxKsc+MJtEQ/j/lvmKKGDefR+8rWM2OlGmQ7b6EOl2Vgn2gXev70fkg4MEbmQc3VeRv1QBxzkLjn7dG5JaXnmCea1xtXl/rePC+5tKrlUtKjCCxJkdVbcPT0D1eiGO0sTNZWHeWY3NmD3RyA7N5Ra91Sr9JSJ5lVpIhSXkl+RSaxijlxy8Na6tMyvI4hRD3efCh3CQFjTc5YsPEirurb01EHGupu+hw6NBtHb27Wpzob2DDIfF3QRMKTqqhJjnHPXL890m180ct0H0hDJfW6N0ZRBpdnhilr00AG8Gzm9UDK7vzNMXvyRCgjfbIOBoa9dXBLytSAQQi4yPJGAOanY0tIZmjL8kVdoc8HdyoqXPZ
 ZgCVWHyh
 pRng5WozF8KsY2JTtlAuu7lYXLPIzPgWK0tsFGXmGxn8AzVkdMnmgN3Gn8kSV7EjRiv/0TYdhI1zcwARHzeGWqf4wMdy8VVYIAHYV5UORyTkPFUK8ijUEHEh2t1ZthSJ8Z5oH4lDv6NCSSJiK1nNzlcG+IhG7Oi0pYJr0Ei33rwCOO5AiGtK5hTlNNjMWJiv/v8qbbKkY9N2q2XxR4kgWBbMM3wtXJ95z9xXLWH3itTjLeCAiop/NC1AOC7k/KFrnDtwSlaEUZ3wdsu815CRMvug2CMehnPJryicxw0rr34cO0NtcPSqYgW+pg/DiG47FHdh75N+G2SQaXYY9uJVHFwSRFZzBrMWIU+u85wcg95bH/AKAHFT0OWkvQZ2xK6AfXJLS1Lvf8XLcZV+r4ZYUa+dFFn9Kr+9LwiCHbZWD6phfPLSuVJj0P+lcwWBdwCe0AUWbyOs+/4pLGd6fF78cjFniv0y7NgGpGYy+Mb1cFetkD9bsk/yoJFiDaHQnbkdh7omFGGulY8jhaV3mEnjHISd/dHBTqeRrJHWkO1gR8mKPIPeFaubIHS+jjXRmx6ByDuL4HYB7W7n5eVm42ZmnNiEqqXRxi1fcgHYutfi9CZg9uY+5i7rQbz2oL01QpSWDFSc79ehISv1eyemCqWxIchuI8MsFt1TQ89KgUa0Ma1Uz9DzdVS+JxPiYduO320ZqebN6On25Rz0Ief2RjfEOoBWBcZvs1KIj2CWIGvxxkWaLxOwDIzbEOLgexTALM6UrYejU1Arqx0FSB+KFvshOCcnAEz7gSZXDKuGp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiang,

On Wed, 16 Dec 2026 16:47:12 +0800 Xiang Liu wrote:

> Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
> when !sc->may_writepage || !sc->may_unmap.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

