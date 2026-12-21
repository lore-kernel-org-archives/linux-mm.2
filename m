Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B299606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vyeV6zO5
Received: by kanga.kvack.org (Postfix)
	id 2588F6B05B6; Mon, 21 Dec 2026 09:43:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B9E26B05B8; Mon, 21 Dec 2026 09:43:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 081B56B05B9; Mon, 21 Dec 2026 09:43:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4E4916B05B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:43:03 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 97F6CA14E1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:43:02 +0000 (UTC)
X-FDA: 85568257404.17.03ECC5A
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8B24310001C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:43:00 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vyeV6zO5;
	spf=pass (imf14.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797864180;
	b=P3Wc1iUm0GVyYZTKE/6+ryFtq5MHZQyZX17nS+I2713gNhzxNlga/HidDI2KSa+qpizNmd
	F66z/kLJaqD1y1xqtlgjT2CRc9X8l69FKjVHLFOEuhpDFSEpozF54xOQ+RHypwG1oIc1oS
	4gaaMNLqtLxh5R5wfIjJhITkh1YE5W0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797864180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YcPVJCH9nRzdTWCyEYIxxweIFbPpxypTbaFbv3B6S2o=;
	b=3vbr9Fc3z3NxaaetVp20AI93Iyt/4EMlmayuORnuAfpQLX5XSbCuzMMCc4TrkZFEA9Jwl5
	pNDBAc40O6CBROESdKdNop0GPygWHYaB+ENbWmxGwyoPJrljDKCosuuU+VTP5RElaorPMI
	7ncL24EmWqSL13pwSsZwqJVSCIupKfk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vyeV6zO5;
	spf=pass (imf14.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so200367f8f.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864179; x=1798468979; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YcPVJCH9nRzdTWCyEYIxxweIFbPpxypTbaFbv3B6S2o=;
        b=vyeV6zO53g3R8kBFvPUafzCpc7lnLZpn7c211JIicDM3OR2RKGGFtKlyJ5hpFkqMyt
         9pv8xeqVR9fb5IFQgglNN89FBFedDGFK3KAAOz4O+5UnffSNfkXmf7ffERbvnyH0Tlkj
         C+qUAvnCiVlx3aqLD3xnQl56M3IelR8R05TNE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864179; x=1798468979;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcPVJCH9nRzdTWCyEYIxxweIFbPpxypTbaFbv3B6S2o=;
        b=kjevGCHBbuRJZVeZYdJfxsouUTPXxuVl6ojrtmANzsLzeQVkXtvL4CC2UO1jx9sn+B
         ICGxFzJsbZkAAWEWiU0ZA4iJudFVWM3ClpENlmcm49vF1kxNRBEy5Rl2bXQDMlLMb28v
         9n6lakkPBhCyFAg+g+u2RTZ2Zi4op2A0ZofVTXzkl3JyJ+HSX3UV2qC5XhDtE8itFX6r
         qjxT9kSwFsIgo4U8+ry+CAA8QhS1/oZwdjPflTyKh+XSWGn/rVg8dukkjEMSJhPZQKVD
         +k158Ir50nK7n4UfFbEiZ8wLg3VC+n/33TK0vSzq+U6aMN1w3rOeDWNC/hMMVhEuuuM3
         FHZg==
X-Forwarded-Encrypted: i=1; AL+hErH9MfAQxYIcuqWGNM0CP/b5BKOpZJr4C0KLmsPrAWIpsIY9+9lrJ7KaXwKRFF/8LyGuIiHpsOsDYA==@kvack.org
X-Gm-Message-State: AB4q+uE9df476CxY6iZ3DHqSTXK2Ik7PxwnDABOCV8T96mzRIaCFL+bt
	wABuMheekmnQvxOqDdJLR7qA0KBZ/pCJAzm320GiUXLQOITYd74Y2Ghirab2ZevaM06FKdRjHUi
	xJg9r3IM=
X-Gm-Gg: AZFdTZfkmrqATTXHE45UlB01gRkwL62Fc0t/ICAjFuwVjr2okFLg9KuxLs7AdNfn7Pd
	faNVoaHevLsntWTXXRUX467EKwg5JuIa+XJBVge9dkPziZ2zPucGAfo2NjIWDTEml2z9bvpWnh2
	LivivkPmbxBsgq6AXoImkZVMVg3h5ROiOy1rb5GLASC45J3YZ/FCTiXa15X/4IsSjbSH/KtgzCN
	MRUXqNOy7OM6YdnPSbI43wPTsF9EJw+zEoGFLm9WQThGu4g0Qsobe0R8nwyyQTOzLYq0Nbsvsyl
	zYh9PEOeyGoCpucETCcq67x39B+kDsFixwA+8zvt4CSOuO8Zyr8sIzBDiKe5nQveFhpmwtjRxdH
	sTmuFj1qUCmgk6dSpAl07yHaZ3Xv8SJGEd8htv/hRL+xmQlLxHzdpjcFBfulx9RCstQtUrqCjqg
	DloLDj7pLzBDtdDCGpF2EqcowAayGaLrUa8+DDcwsMZINqM/lhWkYVMFGsnkUHeM2IwW5w7QKQ3
	KLEhLyctHo4ybTQYdjiOiD5p4mevXwutY0bd5JnqAqEvjlpBZYCfKdGAY0Hs8i9+AwNG/Phjd+5
	KuYJspc7WX+T5sMfiUuqdgnpLvjhelOMagHtBOCjvs467Bqo1k+lwzt3TCxkIVphf6RXX6pTiNH
	FPCtipCdjf/6L/+wVxfSsy91XKX6sfSbEMD2uBlJ7qegh23BOWgXN4TEgUeOU6x29PaDDzrHs6F
	XWX9G83ysey9pcfB3QvN3rxIXR5Y9TrVlk4L7rhj+7xIrZYc9wINeyiYIMjqxe9COLQqvFqNgE7
	Y3fiAFjZA==
X-Received: by 2002:a05:6000:29d5:b0:4ef:eee0:2474 with SMTP id ffacd0b85a97d-4eff79a3e08mr377415f8f.13.1797864179156;
        Mon, 21 Dec 2026 06:42:59 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm17683533f8f.16.2026.12.21.06.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:58 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:56 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayk68C-rhhHm_HsL@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <sashiko-outbox-276318@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-276318@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Queue-Id: 8B24310001C
X-Rspamd-Server: rspam03
X-Stat-Signature: t3115eg1qjh799z8gjo77g69mkpbs1zr
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797864180-411178
X-HE-Meta: U2FsdGVkX1+qwaUmXPeG4Kwx/Ikt7Loudr+5g6o+MpwStDXU6TMXR25rNxPwmRPUGmICVVh5fbzZB03E48F495ieoa0u49Rc4oqB7pdX1YaUaSjmgIP6fZ2sIWBROdOS9WuhEb3W+bRUwhdXO6Di2gVP+xIAub/IuNrz30wb1sMNtXr+6aAuAa0drZeC5e0tXJal+U3V/lCfypfZVFaWF9yKnquegufV9YpGKLhLyiEwYFM0po7cUsCKfoJmXcMApD/AnrVE6X82/aDw62NmxvY6CjwKVHN9+OdXZgHUrcb0AnJKOIslVDISU2PpYYaaZSjesaPF+qvQcgRGmNnCRNm1ALEqmrqNlUg2Z+PXIWD2zP/+BRKXKdH0cIDXO3NrMFD5h+GeWjzPxktdQu0lQ/P2K3LrcWPhbQMk1y1AqhXg3XTMTm63xD+3QImzrd10J9BSWdJq7kztJ2YxuejWBzdMWw+ZFnGv2PINj5FkmdlNa9ZlSZnSHVSDkdKtn4Eo9tSbkfLTsqu8L9vLvcPxoZQiqyRbrn25xNxxC7r+EWiRETqR8oG/CqearBWkQKXr/3/B0mhPA68kRAI+JrlWG1eAnLTbqIz9qN2km3q9pMYGknCA39GPBFLdAvlz97chxueyIKp86RcGmZPk6YVDYUwNrZeqH8+dvEmd1LrbIQ87x9Z2ribd35q3Mm8bRlrrom5YRG2YijNHZ828c/Mq05yNKkXBQhJUghRiZRKPLChu+nTfB0/DFmAFLU15kWcZVJMAN6CVt07Haq0+7Ak4x+DeFagJN6XyonojbEOBlAbbFzkD7cAHFwI/qGUtek8TswVNykDI4jUhV2nphwpFbevyFGfvFo9S4drI86LPEp8NpiasrC02wb24l4twGQQtN4iKNbklvsHPpDRh7I2mOKx4pfHClsdeuN942psRT2SfX4jiJOT45+fvr0UDJNbuEwycZsSWKCWjlZmqnYj
 j3al6CpV
 lmRHAguAZteU13HWorQ/lDas5JUvJhzZb4TXmF/PZRZFgd/qtyWuJADAD04SXwa+CyUm/WqE20pP3/eQztaz6BeB96FXsIjTPgRyRxbLVxYfzCyKd7i2g+CqmBZ2S/ysAeBDxvcvIq15kn2NMv3AXjS4wWrU4ERbIACtAIov5B6ZCH3iM2ACb09qltG8w8Pu00n7E7XMkjH15Ru2Dftjk4SiCyKxEZRPJb5ccPulenE5nOcnoZAQ2oCwFYYii45xdBAXsEfCPKGlBXb5OKoi29VJnx19HDPbj0YpblpkGH2Nmrmi/KZFGs7akZIpk9PECtBEX5XY6mIJIUK+uUbvnPJaUtuatsEYkPUwwF37Wv8Cd9RCxI7X1fVp8fB5vd66gJhIRnNRmdlmqFo4zunGt5IsUbJZoJGJRqSq2sIS/4rNGoe6I3FXiknhd2bLeMyAE+K7EK9Ee/5u2DtdfOFqavDkgg5WYyBAfalYMYwrjo/Q+xF6aG7zT597MGpWDVi8mzgIKncjuAHO8MfCaiGPqmOPvwwOf/8NkuIq4VD+6n1Y2BpAlkrayGCgPPUHAuPfxwPgNaS+nL3sxT48DEH7Aqw2jgWEPlODfzimFI1VSbaDDHYZcwKnN6oOV2nxMI+sVHxM4Skut3wl0UJO6df5m3gug/IdA85QlcdoWw4xjxp5ZhGuwu6Mw3vr2Kp9en79h15CzGRXURJG7ywji1u8Do8bm2epT/E+kNnV3868+ds22ExaaK4w+TqgQ8KpGGPJDg8HHfLJxdy3tlfDVGGia3v+XjwE8kSKyaPSSIQu8/kzbtfrg3CtdFEusc/dfMaNepr/6+FhQF8wOhBsVrI/BnlAlMGBYx61OpHFUeHSRQidXjMizn/Q6ARLM4weroqxdiwQH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Should this be cond_resched_tasks_rcu_qs() to match shrink_many()?

Will fix in v2.

>Can calling shrink_one() directly here cause O(N * D) protection
>recalculations and ancestor cacheline contention?

shrink_one() already does that for every memcg that shrink_many() visits
in direct reclaim, so it's not new here. shrink_all() also only runs after
a whole attempt at every priority has reclaimed nothing, so I'd rather not
give it a different way of calculating protection from the path everything
else takes.

>Does this loop need to check should_abort_scan(lruvec, sc) and stop early?

It now stops on a signal for proactive reclaim, as shrink_many() does.
Stopping at the reclaim target is intended though given a full walk in
shrink_node_memcgs() doesn't stop there either, since the point of this
attempt is to get to every memcg rather than to whichever ones the iterator
reaches first.

