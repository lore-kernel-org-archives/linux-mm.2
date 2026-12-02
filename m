Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A84C606A339
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:54:59 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id AF8906B05F4; Wed,  2 Dec 2026 04:54:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD0B76B0644; Wed,  2 Dec 2026 04:54:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0CA46B0651; Wed,  2 Dec 2026 04:54:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 81EB26B05F4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:54:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1A64B1C2740
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:58 +0000 (UTC)
X-FDA: 85498584276.05.9D3934B
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4F33340009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:56 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=none;
	spf=pass (imf04.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205296;
	b=uVQNLqgceE3GZDJ0V2dNte0gwz6D612T/5pQegXTjS29k0PyiP4tIP1rPdcePOVVfjKP5Y
	OsWd6q3MXWfWSwroTab3pFzQ8mqEKdLiDp5nbx4fnohQ5VpQ1Z/fMmUpjXPhJcRnBSwbs+
	U+sv2+btcTUhSAv7uGJBsbXwPS8yG80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205296;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=e5SSuiJoOdB8hf4HH+0HtwYuui8b626VoJDwCwDttEQ=;
	b=pTb13H4KkbcVObpupdeHrOBSVjAWA8wI3CjbQmtPXWNHgj4/1cED+cb7DhErSQLyLpnIv1
	b7pMWINKPKO8py2S9HPY80ykdsEe9u30tgs/QKfWpbVYw4Xl8T+KUTB9XlbckO4rud2edc
	cAA4NICAWr0pAsC3aCbF+6HompUy5Ak=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=none;
	spf=pass (imf04.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118654775e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:54:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205295; x=1796810095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5SSuiJoOdB8hf4HH+0HtwYuui8b626VoJDwCwDttEQ=;
        b=bW2l90q5y8xsAycrcvoTMVREvL+DS9dFVGCSTGYDvi29O4YAKbCmKh9CqvKnMii1IY
         P9jQJBZU9C/nF/ujYVFoXbTfkQIO+1rharMlB8ju68Vy3F8IGmv3G/zIyaSFkKWGuNfQ
         4mHQT4sBkmyanCwXDYM7pp7DpEGn1saUWNkrY6lupZ0ZO+Ge84e6z0RpuCu8cOJGL7Cm
         JMGF+xmrGVHCYPVvFeu4C0jQi03e1RSeMTZ063GPiG6eM4+/e5GhyfYjI+vFg2Vctw+l
         iXWmAymb/z7ROceehJzJe68G2YVAUX/E/iLDK2IIlQ52XPmFQAie2YuiLzO45SgmAz3v
         1Z/A==
X-Forwarded-Encrypted: i=1; AL+hErHCP49Mc+ebpyCHIViy3eS/rBoVNxHnRx7LnOCIhxzLWrO+FTaV6PjTQz21H1twLuD5jFJ6P2UkeQ==@kvack.org
X-Gm-Message-State: APuU4Z+aLhCra/6GS005jRUouseXsuRin1BJiYJyAvWptU9wl6vuJAzr
	NQpY5Arhpp3zmhOtUIbxWrGRwdYzhPHw1j/cqtD3Oa2VOnmcwlmvDaqx
X-Gm-Gg: AZFdTZc8dkDmkPOv9bUG+s4+TCMFPJgAgXZaFwc3aa6NiUNMMjpa9kAG9BCy0EQ/03E
	5w/DDSonPa7fQtJIgV9jG7zYbQEbQwPQKTKtesi+PIKiTaTIL0XaQ8pjHBBksT2lloz8WMsXzhJ
	XiYUPDVjq8tLNQFV5i0f7YR0lrlf4PJlAQnOASeLqOW4HusHA5FR5Jt1/hUTL6mcshrKIyKpYho
	HdjOu6MXfo8iwTNT+Nip1h/AGs+wOJgl4XSh+mBNQ7GXzuBYkCoB/r6iI342yn6x9xirdALVrHP
	7nYginTk99eWj8nuKe0p1R+193oOY07azSSnkmEnbc9wr/V5HqE/9vfAOS5Kwqw59V7iScrWApQ
	u/bFKzryx1plkfbwqI5eb/QuC5CuhS3gkEvKM4TIdO4AYZ8557KMjQLpTXqC0E4LJQQx88xG+VK
	e5oFn7QVwm0vkjkDZHpSRsC193zOvlIAXs2pKKd+qdEG8sY7uKzxoiA+1EheB9BpigZ24c55DWe
	c3U9x3+58xaAooBpnFKixyNyUs2b2d7nRIjG+jkxVloaYW2njMSOmCQ8lAezfAsj7WwzUuAm/eG
	L/jgxirZ+wK7Y3U7TzNxk/UHDUESE9oU+9Lc7xU=
X-Received: by 2002:a05:600c:8287:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bb887e064dmr795143845e9.1.1796205294793;
        Wed, 02 Dec 2026 01:54:54 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:54 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>
Subject: [PATCH 0/10] assorted oom fixes
Date: Wed,  2 Dec 2026 10:53:53 +0100
Message-ID: <20261202095450.296675-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pwsqosggha6gri3mugxzfimcd3bighh8
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4F33340009
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796205296-236523
X-HE-Meta: U2FsdGVkX180YsKWZ+0pnvulhJGliDVvz0iGrXAZNoUAecjYdI9+FcAmkiI039l/xpJz3j1duG+Z/RVKLfbTGeDI2Bwq9gCPIJkRMRaIk7pq4A/V9uX/RBfJxAA+0f6OT0ce2bOsN7o2SmX3sAxGghxaJMOjgCpWdCJ935f/W9mrZQ3i8abegS+IqAN+3NoPe5YXoDZpS+dGvgFKrSSCI6TfhO6ezkgRY6aE88ScCtpVtd8yRIOV/6zh54uz2EEiWluuZRIGLbmkVWlC99HVr+sBXzGYeVvyCOskKKam3PX9rBj9l+XZWukPc8cOzuP4fUABvUdiv4Vs3h6RUi12BX33yLEXCxI8VjrM+FgG2eJeYKQHP9TjFfGHXU3dAk2Cf3R2MAdiXoJIxQMmOtV1Agpf3HEz3NYQLQcYGZPjsS5UV1frAbZ80M/Lqln3PCwPnwWQe8y3KZEyt7lIdNDWnTFu8ktqwJTvXUjDJdkRAa1XRkjupeWVbqO0ZvcsBpekC+MgKtNNalYERLn/nA2S2w5pLYKMy0hxm0kqPteDXlratfLnYvyjgQ/3BuBBiyQiOEqibOeYWQn5LPn+hbk3epjn7wZ4cdauYu85y8VV+pz4Xdyl6ANeyBVxbK4LoswLoD71Vb3VpURgL0T7X5tx7bDJf+QhvnL5lENalmNHi2jRU0a5Ch9nrUyDbM+lFrRuvMzpT9gW4rlDgm/5+TEvzx5PGCCzxNNVc8KKTF66dLIg7mPQsBn6R8fctCKV61YFOk2GL8ctt+MF4mbAAF48ZvOYX2Asp14JtTGD1otdQD5BgcP20B9JWyJzxbQcL5egT2n6SxMQje7W8pbm/GAyfzBKta9sN01EplrdT76x5+ep+uChC1CmwlK7l+M8kGyXzCjQF7nCChhLs6M8xLB6vYxrIsvfE3SAcbnlich4Npjc8KPbgStf2BRjbAaIKMvt/GkD2tr4UUd9hmRSMio
 j98xKcJr
 zS4Hz/PDpYyCPMw/5ao46JLFPC6HTu45BVASFGqx8oxN/rVf6fJ3G+6zgaBINYx9sRpoVzJ6a1gEfG8xkaNt+tfCAc+2dKvkXKiwLomkVuO0YT86c/k1obSPyfBIFOG3QIgcFQNSrW/L9DmB6O+gjlUdRjx3mANX05WCL//AdVJUA1aiswvAw2UJW4rvNY2k1SLpghEHnEtMLQoDQX8pEOMmMetQahpi+kT0S64CBdA8JuPPcr67kmS9lRna+5eZD9zklU0q10de2rsEdSeBZXKR+IbXtZIQns6fcCZHdNW/dLe9Fki7M6Pje/m4QHZPLII2DtnoIadJDRlJzHqUgE3oKw3CK1BfpGmivDZyPJrIstpSaYtt/+y1nimqCiYyViZsh2qDQ4ceKHaYEftuPlDMImvQQPLqZM3JMNrwe56bB0A+RhH3klUyPFqznhWBXEMcPMyY8Gv3tgxp4qniDee045w1H4WBDYOCcZpe6Hbs4TGzsHAuqGP9A7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,
these are assorted oom related fixes. There is nothing super critical in
there but the patch1 is using a potential UAF for oom_disabled (v1 only
feature) situations so I've marked it for stable explicitly.
All these are based on Chris Mason's reports so thanks for those!

Patch9 depends on
https://lore.kernel.org/all/20261113-mason-migrate-et-al-fixes-v2-1-50a2ed382b61@kernel.org/
which should be already sitting in the Andrew's queue.

I would still appreciate second pair of eyes on these patches before
merging so please take a look David Rientjes and Ben on those oom
related and I would appreciate Johannes input especially on memcg
specific and the reclaim specific ones.

Thanks a lot!


