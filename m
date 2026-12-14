Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31D6C606A33B
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ueiRVIBB
Received: by kanga.kvack.org (Postfix)
	id 4D3E86B00EF; Mon, 14 Dec 2026 16:04:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 484AB6B05B1; Mon, 14 Dec 2026 16:04:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 373D16B05B6; Mon, 14 Dec 2026 16:04:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0F9986B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:04:18 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 952ED4055D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:04:17 +0000 (UTC)
X-FDA: 85543816554.15.159C4B7
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf08.hostedemail.com (Postfix) with ESMTP id 8F09F160018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:04:15 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ueiRVIBB;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797282255;
	b=Cwffc3hgbK9Kl2+sq9uZTE+srkj7oZyWERGVaz5VdiNyntRQ2MzxE40OlsISRa4yRYjNCz
	B0kxxy7tdIg7f23BWySAAcJOgCQI97MdtcNTzFIHHt6i9f20fPJ0CVcIz2gQc+OxWfSuNS
	1qR5aO+dDOS+gNw40IAUKj7Qjfjk4go=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797282255;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yNgI4r+/9BeUo7xzUphARpVHrj0jPzx+7XstZLxRhRg=;
	b=pGkblQkiX6TiJGsl1qqjcviNwGVGgE1Su1/KdjGJJKxhJbTsZwOXFujUoAeJK52IJUX7ER
	+jkQus3KRcNM8nWcNSBvPVrfD/Exb0jRD6RGF83v2z5cbeb8mtRB/nJmmFpyrezXsoyncs
	tRcg73nQJ3Cp0EckuPF+e038aqmz2JU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ueiRVIBB;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so33362f8f.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797282254; x=1797887054; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yNgI4r+/9BeUo7xzUphARpVHrj0jPzx+7XstZLxRhRg=;
        b=ueiRVIBBJYnp406nd4l6q2UPSvxpcTwCIODVLfM14yLXKonKjIJXQRfRJMwz3gngvk
         haD5wvyWHBgWhzFsdTls0uZtUjYZAVSb1yb6ztwBdUX2o+AZL2HUfu11VUHDbBrLuouS
         24vbQdNxujt8J+ivxFuhXJnCrwIlI9D+gcMEg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282254; x=1797887054;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNgI4r+/9BeUo7xzUphARpVHrj0jPzx+7XstZLxRhRg=;
        b=K8CYPVw/MFc7en8KzOvthaZgWjct7oNr8u1HHMHk+y9q7HR25F2L3UKw+L/KfSCmLZ
         Wjz79QnQlfnoyWVuq97Jtx3i+sPGb3eREGT/AvVXdiYJgBsOl1/9uD3TIgQtUF0CD1wW
         E/7861iT/BO/YxXJ0ulcdASDEeWeXV+H/fmhwpKcUCkK10AgILmJ8eBkbVD1SI3h6BfJ
         z021CvA6sAHhuvzcr0mNGAOKBNCKqE49SVQFvBMXSEPWeg0mYbAIsjX6B6gnj/JVib3Y
         Qallq1ZqnzlrhqpTm0eshECnoLZdzW3ZzpKJNAZEaKUo5t9ZLRXuWnWgTenue4byyY4v
         tR3g==
X-Forwarded-Encrypted: i=1; AL+hErGsaX2x5ewqbDAPaARu/bM0hhR/PfbCo3uf+r6HJi3w9nVmpljsqceRQ+Swthp5Tjz+rjqhEFMPBQ==@kvack.org
X-Gm-Message-State: AB4q+uFTTKOvb2NhMGRK5GhRf2yuhS4zbucUhP6p051t48Ulw+F8CqIR
	bHz2i5AfscR6A3RETt2EB2s+Z6BCBSOy99oWmKgRJTuW7nvudC/APcZhMAs6i7hQ84k=
X-Gm-Gg: AZFdTZdDe+uheJ6SLzlz62l0u+uoNjmvrgqdvPsZLKTtMtZVMWppmt4fgDgeWxYqB89
	DhAoyeaQekiygwStE3vSI2tzCQWfcpnmBNkciR5ZW7Mm+pWmInzDPTpqTMoz7K/gQQNsMDRK0Cp
	D/dnjde82GF01EnJ6GI+c+QRIfI7saVpFQcArn3rSloQq2oFCFEuBFwJHqZ3PLsxctdoFxnio2a
	xVe+DkyRy7BxZyaQTtv6Jt55EfUk/ZcyEQXBRwHEb2nw0G+NUF6twN1D+bjMrEh3ILLgmBuDrI9
	eVeooNTYiajIZUezb2GESpTzwVwkWEpVrOBwJuQoyXT5UMb/yv104qD/7boQPO0VJPJpULjz6f8
	aGsatuHq2rwAoH0lmc9UfDLCQBACoo6oZ/SaDx8rTOhDk8WD3RZCnXmDnvSmlGKy523Xeyj+FKb
	ACG4uryhblNzWEXS4SnpJEeh9hTm5tu3V9pvs+R8v379YvSkxwUbSh/yr+KD5FsmdYbyAGrFx7P
	uoFerZ8f+/BNh4Xy42B7mRv7ZSDEe+D9KAZqKr/YAplUYOpbJQrZ4KmXpECUG6dt+DzOpkfqbPf
	FMMTEtyW2NDEQnjfjR+Ew5UWrUdyNgs0zNdnBMHCk9mJEBMBJLPM4+aWjhP8ugkzzar0FERc3Y+
	Ivh3Yv6mAJoz9iXGBztkoes6bimUfU2S2aGysNHdL3gYapZzNUrV2LReh1AwWuxej3b1l2xW3jg
	JZ2VjnfIH52h5ipciIO2dMiY6qIHubimsolmXwtjcXnGKaI4cGtRdVVdxQ3M6MpWNdY/D8Kk0eQ
	LU=
X-Received: by 2002:a05:6000:29d9:b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4e4e69a11e1mr10159760f8f.18.1797282253608;
        Mon, 14 Dec 2026 13:04:13 -0800 (PST)
Received: from localhost ([89.37.173.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043ace35sm341884f8f.42.2026.12.14.13.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:04:12 -0800 (PST)
Date: Mon, 14 Dec 2026 21:04:10 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 "Harry Yoo (Meta)" <harry@kernel.org>, linux-mm@kvack.org,
 Tejun Heo <tj@kernel.org>, =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
In-Reply-To: <sashiko-outbox-269358@kernel.org>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
 <sashiko-outbox-269358@kernel.org>
Message-ID: <ayBZyjb15ml0JZ2j@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 8F09F160018
X-Stat-Signature: pi1ghmwmy9xq9wffxo77ugmgekfzia6m
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797282255-453527
X-HE-Meta: U2FsdGVkX19E5e34O9Bfl/ATwZ9DYE5JjKKGQQnJ+Y64nb9z1BP5sZl3qeLQFD9pnqBl4kzzoiPuq6thj2HMw94Nxp5QO2Y8Z0XRJmo0b7MNCvzlxFirrkUBqeUOySyCcMLfY79zIZtTq9Ads9w9r2LcAtxkzg5Mgz7D2+M7w1M7XSNw1BqrHOwv/Ufgt5UEiE7XOavioMwvq1wy5s7b5eEOWxoYgE/7zdSqAZxHCDq0ikxWu15+Cx8vImGoigteo5ga7rwF8vi2kokwoHSr9tMfipCZnjyR6qQeRczlRj3e2xj9Fos3E4vngAjd0cpt3BO22mumxJuyvghAtWm0l2Ok4bJbfLY13hT/9sKlsZWFArFg4HPi/Onr37fMqOtQOBx1H8rx46osBdkiZqU6iFmsb+F9oDEl4wgKNEcCFgBYuHI/u0lJa2FYDQ78TCNzbJDKJxx7oUlGc1AOJeBKTjL3UmfvGZPpqCKHMy63jCBn6hARK8xISo7UGgb41i8YxJlfGMoR36WAbbzJ8ffQWO1QliUV2ugSnl1zcnxxUiLc6DMywnIYcIbpMl1L8XLuMsDYctRGvPG81Y8pX0ZObtp9UCgAvyzlpKGE67r+dyhx3p114rmfAg/t4vrqQE1/kkQP+TdazGY0bHoZ6n2Gaj/U6/VQ8c8eZsrLDzMx52ZQpUNznfjyzFYhMOJpboo6P77XSKIXoDqmz90Z2uc4a4FO02+YG3p7tn0/Y8VkLk8uMB/VE4KXpB8E30UwqD5xRdvuvW5fWKTopc58FhvJAv9Y+uQ0yllTkw5WHXbACbM90uypKA4I7izYhLNlR+o6on3DP1RIaaAmVcKv0Rn/EkitEJovNiY2gG6sh/ww3SQh8/YQ/rbhpVKHLcG5aXJqgh49LrppIlAcW/Q8OUMdRMjuKOBKwg0zXU9vLvc+ZsmeKp0X+rugnfY4Ji9azqFAuR+ZxEPqiXOBJL160lC
 iqFcbXFI
 WzF01QkYvLAf2na/r+mJF04G7EBf9+1Zhz9lxtZ3ktI+hdyhCcW7UD92qLRCgUuvlfjUcfXH6ItPJzWDN0HUZhCMPezCB0NdY4XbzgAgoQUo25an0aapg1h39dPz/1QdKBy/ZZVHQq92MYmO1sDGb3T50O2E9Pnrgkhe7i39aepaa/tz5N77/+gsXT4le3AmV+OnB/0ZzoyrV5Gq45gSpcDJidy2OgwHbykzW1T+I4pdzA01r2orl8HLaNW48BbOOaw6oNrZLdh5QNoSwMas6Z4Qe1x3S6SbULjXA44oXCyVn8Slmbi62NSExt6zeT5AV+9stfcyxFP5rX6Jo0lQ96ZX4V64KCKnbTn5oAJ875Usf636iYBjL6hFSMwY7PxsciXRSq+3zSnGqAmZcY/udHqP5gRWORdk1cyBrxhwiH0ERiHqTj5iqhwczg4bWae5jKCc3O0wACL0pX/l7QaDKDLOtE7EbWlQfqCfavk0ajrzezaWzC6UT2fu2dye4GhJ9+zzfKiI1g2Atc6Pyg3kZhAtleg5tNCcEX+RPh+0zpyyQNK77/eEr8m3YygBUiWrRl7OpGlxnxDBBvWAxxsJun2qvv6Gg8KCo8/1KDWCTK2UN88jeyrzSCDQVnL9vzKGNYzSGDPPqwWWSJHkVy6de8jtTt+6uz4B5NdQX2fF8cQWTHIrYl6k+e1qiYihn14c8bI6p3t4hL9LBHXDNFllCkaKJ/yTdEHbXiCtU5Bo+l15j+H1nq6ddPMoFC75fJUHQiEMp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko's reports are all fine and don't require action, this is still fine
to merge.

sashiko-bot@kernel.org writes:
>Should css->flags be marked with READ_ONCE() and WRITE_ONCE() in cgroup
>core instead of wrapping memcg_is_dying() in bare data_race()?
>
>Bare data_race() only suppresses KCSAN without preventing compiler
>optimizations, which is intended for diagnostics or heuristics.  Callers
>like get_non_dying_memcg_start() and __lruvec_get_live() rely on
>memcg_is_dying() under RCU for stat redirection and live lruvec lookup.

CSS_DYING is set at least a grace period before the memcg is reparented.
There's also no repeated load for READ_ONCE() to protect. So this is fine.

>The underlying race comes from plain read-modify-write updates to
>css->flags in offline_css() and kill_css_sync() racing with plain reads
>in css_is_dying().  Wrapping only memcg_is_dying() leaves direct lockless
>callers like __memcg_list_lru_alloc() and css_update_populated() unfixed.

Those don't go through memcg_is_dying(), so they're separate from this.
css_update_populated() is smp_mb()ed. The list_lru one can be marked
separately in the same way but it doesn't block this series.

>Using READ_ONCE(css->flags) in css_is_dying() (and sibling predicates)
>paired with WRITE_ONCE() on css->flags mutations in kernel/cgroup/cgroup.c
>would properly mark the concurrent accesses for all callers.

Every css->flags update is done under cgroup_mutex. Also see previous
discussion of this here [0].

[0]: https://lore.kernel.org/r/bb111514d227930662791327906e8d6d@kernel.org

