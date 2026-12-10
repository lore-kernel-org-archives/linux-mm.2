Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CB11606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=FISrvOd3
Received: by kanga.kvack.org (Postfix)
	id D827E6B06F9; Thu, 10 Dec 2026 00:54:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D33916B06FB; Thu, 10 Dec 2026 00:54:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFBDD6B06FC; Thu, 10 Dec 2026 00:54:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 93CCF6B06F9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:54:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2B64640626
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:21 +0000 (UTC)
X-FDA: 85527008322.26.A40B00A
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1AD0810000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:17 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=FISrvOd3;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf14.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882059;
	b=dcSAgVc/VhNOAdwV4wTQ4DIDicOT3IOQdBtg0U6AGALmGEGz5+mdoWFzGxLFrG3xaSwVc4
	qnTtz1Smz4RjRUgIhZgHu4/JqQ2tRGW8QO/+dK4dT7bq2CbsOThSIvaLat9sxpNXz5NWSS
	EywH/Y8bOeioE8BnqAhAByaqlOTkX1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882059;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
	b=hszlWTHcFB39ed3eMkDEMyjjvLni1SEIjoRSRQ9ebgvOC7xpIxE5TecdPy+Wu8DNpTFZRv
	M8AGAXY3hlpdUAr9XrSSRUX8ByU3UUdQnlicxTZB3Hk1XLdhPJz581ACgXyBstkVrD1XMo
	zQd3VKa260rS7rXArRo+cXW46bnEsNY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=FISrvOd3;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf14.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so2746994eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882056; x=1797486856; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
        b=FISrvOd3/yAcq67QcQckOOBq9BFxOHR93q411Xakun+FnSlJyiVmiBftBO8SOv6H1A
         GHKGCADBTdy8apa7WkSFv3p+fc3XJUXgE7um8RtMBAGVzmBwl3PKXyiAHeyAsruTKWQm
         2KpDOTUE0Uw4pln8Ec91IsSSfXHvDKRf2X4utTTwoWaCOfGZ2P5bMLU+8jPKsCFVt2gP
         7zHK5wNEmZPHEwJaCc3AJqTC2p2KpAswPkDI5rzyh5ZgFyG0FbssAoqnTI6VS44RdEE3
         x9seSTyu03TjNiC1qQdZQCk4TcGQ5MNCU/Jhtvdj5zVymE36qGnKHMylzFx9teX/eX67
         PbEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882056; x=1797486856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o/iC/1fevHNDcpR+ZrxtJwfyUffHjZCjbloAtDXBf/I=;
        b=xr63ZrNeB6TZ70sR7cZ+j7rycBoUUkIUCaD+VEAcbbPOJl9ZKYbaDwRKreByNs/bfH
         EVxTTf9GicDN2FUQpwosaDYL3bgEtVV/Xa1oSWjJB7FoDJaeXbRp6uIPAjkjR4Bs5xf2
         2k1IHzxBWBY7wDGf6DWcm7WGgo7vFnIX5beP7K+BiGPUJvD3tl3lMz6NUm2cd/kWvIt1
         6TXfUOpz8mWtkJjC50UQf0uz298Ylc1C2YbjK8hafZ2DipXULGZl0ign79tAAuQkOFsn
         Zq+wDlj6HzxZJ26PDAXFTgRheSpUp6v/jqvh52zI++U0khAqclSnYWRuD2ubhmRZSv3n
         bqLw==
X-Forwarded-Encrypted: i=1; AL+hErHOMOT/n9CG4keQYftwJauD8EKBOwEMgXtxI+GXtEYSXDBUZ5U3wUZ30FbbKQrWw2ndBG7iEUO6Rg==@kvack.org
X-Gm-Message-State: AB4q+uEkL7WpHW4C4Epw/zd3FIYNGcZx4FS1mCO7hmiRKbZ4K/rFiKrC
	pA9LIUrG5XR9pftJXMJji7yN91RS1d95QNdhzJldjyeU8NFtAtjRf47TMmzWlTts5aw=
X-Gm-Gg: AZFdTZegXnZD2/f7rVBZEJC7QKWaBqUReEMQ8asVUMw8rVr0fmBWW+W0A0T28k5JsnF
	NHuQTrYFFDKDvPhitMHP8JP1GFWs33hSPMjTgabEpw4BbD5x8yOe7tiQkLIq2Fa8QAb9e+1p/5L
	x3Fck9MSvq4qaEA7UFFzadEeRycKFnZ/f19zQ3XGpuhD16G9EKrXPcxw3KchQJxiIzvoTzpz5dR
	llbiP0kZk3UjGb2W/FkXKx5+KAQdtLNnrke82YCb07LpkFpGFXf8d7py083thJ8tDp+OKfNHtCU
	SFFXoHTt3FOaX1QZ98MGIMLqu+kwX41LbFjMiQv3vGp8wNDgj+s53hjwPo9vtbLTn9dmHRp6glR
	CpekhOAPOdFgnFDKTle52tv2YdUz53FX78bqACR9fFrGHknGFMxdI0tTp4B/oUy3We5OCSd3uD3
	546ibpbckWiMFrDeSLFa0fWoHKsXRexNCoSM+J6e/3XVgV/pRpz7Elsik8ot+DxwA2o9HcM31HO
	TotI1dBG9PDoheHK3wcK1FilmK3qCW43obhykLlmM13e0NtuK58aOggx52khDH7hW/hJg3dv+2R
	BGQYqE+EnAmbIhHOF6GioVXyKBIPcMoBMLo7SbEYZpJhsf7l6/+2Xx4dr5jK2f+Gl9o=
X-Received: by 2002:a05:7301:348f:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389bc5d9c59mr5074255eec.31.1796882056448;
        Wed, 09 Dec 2026 21:54:16 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:15 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
Date: Thu, 10 Dec 2026 13:54:05 +0800
Message-ID: <20261210055409.21985-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ohixmqro49uufja3dhudyfwzwfzbtbwb
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1AD0810000C
X-HE-Tag: 1796882057-354327
X-HE-Meta: U2FsdGVkX1/e9m5lV8ZZJHTwpOUs8oQHwqXheTBjQZ8rARBHb2xy9hlJSHU2gV5T52SSk5AWVI2LRbdfnD+sSGqdVGMSFSwYyNDPbfuexBlcRFD/4/aXeG2Vod4THDyzNvCBl+j9cp9ODsmPBd+/tEOtE4sG98Xa9NDqkO/2jOBLphC1/rdd8R3wv38lTlCZMCs7IvkkY6dQ1LCVAzJ0H4/jc3OJH7Sg68Wo/RbU6sQ6pJgpH5iu5lOYY7XoRF3PUnVqhzG5b6uhk4cBSCAByUELc7CfO9YT7iJ4tINvzclXw66zIQO7mTEcVxYTW2+20YaF+vCePrc5mKxA1zSprWpwon92hJUxoBprDuD5ohKwq8CR3YQ2bI8NFOGxjicNFRs9DOJur9FYSQeSHW0+1s+HOGwqgzHqFwVh6L7AX33RKDkTJ9v2/Tt0lv/1UkjtoqGpVV4sZHYun8jpVzDS6MAP2jbTe2DAVBvmoMqainFFTUScG7io9JqEVUWcrhWtYS0iaisttEdg4kdbVLfr8uWQJFh345brXkSqUy+4bc5oUZ7X58HgWo9TRK2MiZOarfl1hXFk8hJvq+QN7bWyECTS75Y3HimGfa9L2JJZzb1fiy00Rd6Zzvd66PqK4CnkaLkAX/ZM5WCh4bzrm+caKUbo9to8gDtmYzyJl9/RMtaTzh37fDn9hRtAQ3029RFG3Tm3oxgX/IU0BUHdbPyFudB58EqBvu32oyQ1kcUPCG/NFgycxk0GMjhgFqUFjQO10bLa6/BATME03+Uss42w7QDX/YhS12Sp8CnoWWjhAeKxAEjqOeZkiOW5y5Iq1bJnpwPYskDjWEXmcgjKesm3weTzKvi/Z7mTjYQGfYtANNOI2WrqSF5TPW9JtLEJneWM+1KK1pcd3dbIgHnTcgxnLAEDBGM2ZvjiHIMrfoRQ80tlpQ4YmmglIS9LKLbNqEb/lx9Y/ea809LL2kJnkRX
 wSbvSFim
 aJKBj0AOnaFauR66bxXmnqIN6JHh3DKuI5IMdzSirToHvwtMK/lRWhePR7n06sPZGG6Wt7Q65H9LKWlaiKTC4mV9GWptSQjt2c7A3ofqwaZ9IsPwCeLYQZLHQha/zg0M6f9PxIevDNi+/+M5TqwJIjHheIss7Yd8+3NBEHzBsj7Cl0XPKGlmS3ZXSpEXH6Id+GWYiR+Q1KQZ4WyZv040L++cTTsIwKzxQ45g3MiRIY0lOKW6DVqum8csOHITLLTJK6xmmqI9eb9Upqzr/sA32NjjMv6FviPBDxdkkYHqmDW5QM1cSpJH88cp4iAbfGpYXQaOYs4+jzJJxVtd1y3HK9SbqBHxqqHgf4qIuKdhleO5zEjLmGlm+FvB4e2ezgeji43lwaGWapnmxGOLqcl7IMst+pqrRb0msKRskw6OVrpLvg/FOakFTa3w5vVtdKEW+doodh5JttCD2sCICytWrExOxWBIH9lTSywvpwAgsbzUNWE2eHK+9EkD9aG9QApv1GDAuklvY5CKuER3LBmWDfYjlablVNWueo520L4KKJaUaJjcclCUrN+OBqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Patches 1-3 make the generic early page-table paths honor
architecture-specific allocation orders and initialization. Patch 4
then converts s390 to the generic vmemmap population path.

This series is based on mm/mm-new at 74c1390e0574, which includes its
prerequisite, "mm: Generalize HVO vmemmap population" [1].

Heiko's HVO series needs to be rebased onto this series before testing.
Luiz, could you then retest the boot-time case with:

	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1

[1] https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com/

Thanks,
Muchun

Muchun Song (4):
  mm: make page-table allocation orders generally available
  mm/sparse-vmemmap: honor page-table allocation orders
  mm/kasan: honor page-table allocation orders
  s390/vmemmap: use the generic vmemmap population

 arch/s390/include/asm/pgalloc.h |   7 --
 arch/s390/include/asm/pgtable.h |  40 +++++++++++
 arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
 include/asm-generic/pgalloc.h   |  11 +---
 include/linux/pgtable.h         |  24 +++++++
 mm/kasan/init.c                 |  13 ++--
 mm/sparse-vmemmap.c             |  18 ++---
 7 files changed, 134 insertions(+), 92 deletions(-)


base-commit: 74c1390e0574681adae307a67dbdb867a5ebda47
-- 
2.54.0


