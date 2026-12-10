Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12023606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nBbczspt
Received: by kanga.kvack.org (Postfix)
	id 25D516B06ED; Thu, 10 Dec 2026 00:19:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2347F6B06EF; Thu, 10 Dec 2026 00:19:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 171F26B06F0; Thu, 10 Dec 2026 00:19:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E334B6B06ED
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:19:29 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 79B63A067B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:19:29 +0000 (UTC)
X-FDA: 85526920458.26.2DE4629
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8F1C4140003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:19:27 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=nBbczspt;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796879967;
	b=kibOic+k/zZ/acvgE00XyG9MFA/ONoITlHnZyPjGEKAPcLXkh0fJ600laSQpdB0frJYMqo
	FVtcR6qUUWsHNmPBEiAu0bn78Jz6olwVYATXXZ1VmE2Y04toZ+kYklfA4vNdaNGrIzImYh
	OKihOgArpxgSYhiDspgImIcg7yWnIJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796879967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8xTy9sKWFESs4AfalozFa4rB/cMqZM4h39h2p9NDd/g=;
	b=PyQVx0S5Qhr3NwKFfWBEziaTUHHmIhgSDJa1j4ENdS9+rqr0tISHyVuLSp6OHC/85qIY7U
	94C5DsWc6HjzNFdwilyj0cKgl/lKMR1rmOxVYqXjIFzOjsz15wU6uyLUU4XDUMZNL8/nbx
	a73KajnbZtbq/UAxVDHxbA390itmTrM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=nBbczspt;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f22a8515eso144373585a.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796879967; x=1797484767; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8xTy9sKWFESs4AfalozFa4rB/cMqZM4h39h2p9NDd/g=;
        b=nBbczsptv0zit0ijxeYJ5vbRfDjTRzvset6084gSVBLSlsrI6nZW5OC+cVL6tnPPw2
         VAESYLmaP+4GAwxmEnpgYd0gmmqeqa0FyCFVF6RHy1RwvMoF7OcPEg9yDnp3LZtapcph
         Ya4XzX3VcCDMsImSJ+Cu+Iiht7SRvryP4heoqTHuxANPYB8eGvuVL7Ms6Q/afS50Chp/
         hq2x1CUEHv3MIlr0I+kNgrm3iQXHBSQ0ukr1wYkWAOn7MRcRq++XyRGHj7WMkVxYyG+a
         tRJI0whutTLQRLXZtQ+5b9CCkpqFu9vmhjDuyGkTAHJyq9p3bYsii9VL9GDTW2IDr9PN
         HDpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879967; x=1797484767;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xTy9sKWFESs4AfalozFa4rB/cMqZM4h39h2p9NDd/g=;
        b=KOdVdqunlf08/SJ/4pI3lDrBJ2it8iQvHboVgPdMPnHbFOEZV3k0VVI6Ob8g6A4DSd
         6w8bhDyWfC86F8nY4eHeSXySOyIbm4txVYDHUBj7lJep80TLlisJ8b05v8QTkWMmZo1G
         I0GcaEjX9ECuQl63tETwV0W490zFIpjQNIDvo2YJSo0XfUMTQS7b9v4+vJq2Rvx/2cwv
         0AnpVtGbMdIEOqGWKF0NtIPsC04A/r83up9Z/r8sYpyQlq5CcQ1ksmR1U6bpdW6HYHzU
         QT858Hqxjr0tKGniyuS3JpkF6ZtXq5UYuPGriKX3KNWvReWVeJxWv5YKKE9w0DvKAj3K
         +CNQ==
X-Forwarded-Encrypted: i=1; AL+hErGMJ1+KD6bkVSVEzvDf22Ly7oGn4bl35TVmeVZPrRZdWU/7lZgNh8b/tTTdb6cAE2L9TPqDSnsh1g==@kvack.org
X-Gm-Message-State: APuU4Z9FGjbd5F5YiCvHS+AAKpfGzBfPbxGZp2Hs1fjcKW8Vs4IWtr+w
	IaS9wwvq1lNUfYXKlDYy3M/sjHgMhmnO1vp25W5+J2Bwab7wMORSPWdVYiHuvbDqYsk=
X-Gm-Gg: AZFdTZcsLLXC/8RgD8nxA14DvuIIRLYV4E4DsI0/o+0+Qof4DwxYkjBWk7gFjX/ExmB
	9Eht06kKMZZtTjdrbOphbkr2nVy6/KQlGsjKgVqKRPj22NeItDrHQg+YZ+KoZYPC8s0mSPshZGp
	/OkGP5cvqFU4402xqsAfl7DkSKxhWJSIitlIa4V4lL5ugkxGh+RdY4VaRV+r7A2K3hi6amY6sEB
	WK2ZDHzb8w4DcRGIaQvEczTzncXyhkdbU/XmPLelb+LlFD352396ErhsysDIwgKDcBZT2hhBoVo
	4cQNs/uqjuHiIP4+pfM1A9ohmdNw+LoJPc5a4tAA3WsH0lIwlzfnzGksIIT09GquBIIesuSHeBO
	3xKwixTpzygSbt1PRTQi0FOZ16O8JCdHmPOP+lMTdq7G9ClUaqm+8jHTEpiGe0rCuwtnlHcNzt2
	k8JSAwjDp5FXWsDYI7gozvZNjhjDXb78QKpJhXHmqluiWngbhEQ2vMsvjWyviWzR2M9tWVQFtE3
	H52lP7/zd/X0QraxAZibIoCZ9ktn2s/j4kuP1PwWXCZFfB18rHOPQSNeqbOcoS8RPLwFv2lKT3i
	7AclJ2cIdey5O9GB5hxedAKNV6kZgvJqyfG76SYJ6+286a5ate1VLZqbYrCge4OIf74sa0zjSMB
	gj1E0OAty
X-Received: by 2002:a05:620a:45a5:b0:949:696f:c997 with SMTP id af79cd13be357-94ac2f7eb54mr937881285a.80.1796879966627;
        Wed, 09 Dec 2026 21:19:26 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f90b8sm351456685a.8.2026.12.09.21.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:19:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] mm/vmscan: reset kswapd hopeless in root reclaim
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: David Stevens <stevensd@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Gregory Price <gourry@gourry.net>, Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261208-fix-kswapd-v1-2-21028518d649@google.com>
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
 <20261208-fix-kswapd-v1-2-21028518d649@google.com>
Date: Thu, 10 Dec 2026 00:19:25 -0500
Message-Id: <179687996541.3270528.1077325900897376131.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rikykikjjc674jmyeizewsderckgzqdx
X-Rspamd-Queue-Id: 8F1C4140003
X-HE-Tag: 1796879967-967550
X-HE-Meta: U2FsdGVkX19pAhlkeORW7oupTXbrwExeO9uGbvIE4Mn+LNzyfSMDullyaiCQ4tg4s5GC9m5xxDJ9wv1gPlVG8IU+FDjz9DsTMQMo2HpLFJn91DpuFpKB4BjCQK7O7puLv+5hz4SGkzQD16u1sz73g8+Vc4xLBbF9rwf76cAco+AK7Zeoni0q+0TAaHD697eXCBZ2BGCwxjujbYf/tyVmsZxZ9mBgY9QCh4ihurHS6ISSs2x7/QSh3EVl1dkkeN7ZXQLiQloTnSWzwqebRVo2H9QyLhgtx2fEjTZ3Kk4XwUcoBLR1BECHTXGldAOnQ8esS1Gvf9Q2pKeynqty920qUgF+HTZ2s4EGHm9QlvJEwQJRvzZwHOXl/wlZ3eFZVulza3TBM/rCd9Yk7Ld/c3jA5UUz9Nps8zIZzvZBg0tVpAHXHozCkvvUxwOSyAISc+TCp6gdafeAhpoDcXmdX7sjKHezKUMz0/X4XqxmOGps1PFaFRD31yNTmCwA+bAu6cn6xSzI5/WUEVcM5VXNiUQgRbgnye93ieqojeXLtgk48GJBIiQfeNhEeKYUHIhpituQ2Z+60O5GIXQtx9dK3nbHobUNbu8vbEq8vMUMDG8885QPVHGJOHJo9qRVzzT7VSpWVUldGRxZhcp7laQ1pKF/bRJ4cuU85uVVKUJfkpovnNRoBaD+zMMPXiiEJJ66pUfzShaX9uiK63SV9EoF0hi6wGCmx3OqQGajVR3OhKRDcrlIxmc6afrLTW3DycfjSGtTgiKK+3NOJpRWBaFVafyLyH+W51nagDPqhcBCnSAFPWPtgUhoGnIXwu8o4n1w1XNSJAPhfVMsZ47o60lwEROdno8F16MVHaimc3BDtWaR7JrOKUsCs/9sfBRd5vI0X0M2AmnvSp+92G9+XihhNVKrvpuauzJg3PUvCn1IqEDPeRIm+QjYiWZ2gdWC4F5wrnRVRSsXqFIaLubyE5eZWKM
 BNVPCO4J
 GMftZUBJcSkFbD7fPNWfDqHf1ks/DeHo3bnbb2J714oT5XEUhSQQyNz1Td2Q/olZTt+9GKTBY0zOB+tTX0nEdqE2TPL8fQ13EjMW5D/l+9FgCzVT3V+DajVJjtp/HP94c0f9wUDPKxt7nu2cgUlYEBewMrRes8V6jCPdNZntENZZyRuq5kQdVXzbvx4KqKQ/cA4IJ8wMT3yB+dzVPh0J68uQbcRqg8yLkpNEj6lgzpNVfmRSZKGh3RH9R2DP0ULTlGoVJwg0NOEm4RchL0F9J5bTHHsCUcMt6MKatQWgkuGEuMBb7R7u6/yeya2Yi/tsI5DYZXwPtZs7kb7IP+hj6QR4SqbFAHIBLODl90Z9t+fZOKXMEp5Oarp0jGIaBYtQ5HMfFJXsKjnPV5ETjAQMpKO8/5WHCbBIOVqqST208ohIhWX4eQKvFZyvBfII0PaEERxN67c5huypTptHmzusRctv9m38mILbO6hIIj4ovcLFQjJs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 20:45 -0800, David Stevens wrote:
> Commit dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset
> from direct reclaim") made it so that reclaim does not reset kswapd
> failures unless the node is balanced. For a workload where the working
> set exceeds available memory, this may not happen while the workload is
> active. Sporadic reclaim failures can accumulate over time until kswapd
> stops, after which system performance will suffer due to needing to fall
> back to higher overhead direct reclaim.
> 
> Reset the kswapd failure count on successful reclaim in the root
> context. This preserves the fix of preventing memcg driven direct
> reclaim from waking up kswapd.
> 
> Fixes: dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset from direct reclaim")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: David Stevens <stevensd@google.com>
> ---
... snip ...
> -void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
> -			       unsigned int order, int highest_zoneidx)
> +static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
> +				      struct scan_control *sc)

please split out the refactor work (dropping highest_zoneidx in factor
of collecting it from sc->reclaim_idx) as a separate patch so that it's
a little clearer the only relevant change here is the addition of
root_reclaim(sc) below)

-- 
~Gregory


