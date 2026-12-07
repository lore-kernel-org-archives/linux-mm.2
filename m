Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C26F606A339
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=l/x/FxTv
Received: by kanga.kvack.org (Postfix)
	id 69F056B05B1; Sun,  6 Dec 2026 22:09:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 676AE6B05B3; Sun,  6 Dec 2026 22:09:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 565736B05BA; Sun,  6 Dec 2026 22:09:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 614546B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:09:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B0A691A07F7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:23 +0000 (UTC)
X-FDA: 85515706206.17.A4FB650
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf20.hostedemail.com (Postfix) with ESMTP id D75761C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:21 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="l/x/FxTv";
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.131 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612962;
	b=jOmhQZjis8r3LXgJBz/Y0Mn40nOpbIWPNi2JuFBgYfyW6fUBF09Zt7TlbBOhtuDbo0mTiL
	2D4dg3vsYnJxfBBk0LVsINoWzk8prp7VqsN9zSuYlNMVfJoYS7u+20ThRfsYccmY77vKw4
	62AmnkIOPSpHnER+2eMoY+SfxUuYg6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
	b=HkG07HRc+LvddySF6DknV5Ii7yvrHBp+On+CYKaNBG9fx10lZTuFU5JjXaj3pPwR1zgjca
	uprdGz1Rv0bkQQRpLD+05ppaMyx5vtUIcFX5goZX3ggINhF7q+rEOakQ8Nk28BY8FUEcCL
	cjDwgAJD0bgqVYv9maVFHozorMBiBeI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="l/x/FxTv";
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.131 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b595602a4dso4385457b3.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612961; x=1797217761; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=l/x/FxTvZFf5uixAuwW5pBuNOhIhcqmLOEvo5zi9rdQFmSREvPra/X2T3Idv38EyQU
         /aaf3mcoaisE5hC8G6GxZkYvUni3wZtR5Fli5EDDwvaJ7s8Ckb/WjQ/it6e6pQtpWTWR
         h1D7i60rXreHF6DNO+kOrp/7FUW2NVt6Xb9ig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612961; x=1797217761;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=TUyOdq+/E2evKt3zsDzMYrpQfz7QdY45bzdTjccHUq+uST9tuBfUqmI762/dx4rxLG
         oH67FWSuMTExB/iK5gDyNXiqAu57ycCGGMMaIP2weKrgtaBD/+2ru7XHx6bHV8v3uXTv
         YFsfVgShdbGxXnAk0+N9Gx29l5lnuJ26hca0FWUFx/dY/iNIb8HvDOJAoIwhQEZ/fXHU
         ui0guy18v/EEE83oVY9O0gLuGgpa54igKakqErVH8sWuDjCW6vTrpyHXtfrzNS8srl59
         ohoiQ/XssnUUCiUlo2MMWWFOF3zx6xoKr2OZJEK0fLyl0tHcXrKE8BCwZIYHmR+215RQ
         N3dQ==
X-Forwarded-Encrypted: i=1; AL+hErFaKaZn97KkjI59wHNKD9lCtt9y1FNneVLo7G6UQEi9tMl5KQOZRUqhXMsSfwHPJGdGoKEsbLLUIA==@kvack.org
X-Gm-Message-State: AB4q+uGO6sxYkG7UqrwhHc59b1Wuh3eFMrP2O+KnKbUVP2MuaqtyAm12
	s1VCBJjqXOA+3MdXDc1J34sr7HzOU7cKpn7W5kXz/4lzxgWEQoqYzoisyco9ULDHXGs=
X-Gm-Gg: AZFdTZeRxfcD0i2ID0QJp0JFSb+tKDlpjbNvXAvWPgYp+45C6XGOzThmUlsWbIcIP3Q
	A9xngCmRLNcgwQF4FGj7AxniCU2kQnK5cfKyzl1nlt0B9pEIMcZ2a5P+E3M2QU6Xk6Hs/6B+1VB
	47NnCsniEYHk//jpnInysfZsXisCjs7L678/oQ38o864QcqQPorl5t6bvyeyIf3EDYgtBcLSy7Z
	DkNHfklr0pGNFWnwJLt1sd9GZULBn5YkG2vFdart2OMVPm4oKdyei6JZuUnshBIJm7qfLBdPAHr
	03SHQfMtpbD2jgjF5C1jJMZEOQ3E0ZP2H+yjW7wEW1rXlqr6jvkyUs/kt9DgC3UDUYXYmDizxji
	n+l3EU+lqMH/8n/0KFQzJ0yGIJlbgx6ZRJIh7ECBCiAmOdS8X9QrSSQZvXjLsy1SlYr8jL9rp4W
	cDVB8bwLEfF79ejrgMAZ+HPgk+ReJop+EB69eReZdZuxuEKIIhiYL/QOdCbyRYJZLG+lYdXan2+
	OWTHSLor/+BhFXkMGHiQ2xqehAkp/2zm4jlToKbJDxgCfyoQqXSRgDs2FhqpMqAuooonvSzM2RO
	Oxc4ExH+F4Svdth8BPygTZtWoTYDGc+ssHjAOBMDzvH5TRI+mqa9kKDbBAHhLHDbT6uOlgwj8+3
	VLXCIMmUFLi9TWowOuW2spsG68U7QlFDy3hA+GpsyC4IdZpB1vWkPvx9Um0dyM1eWig2hkQYeoZ
	vZJcNeo7KE1FG5LFj8uEbKNFDgw2yoqs8MKwCL3DRWhfFtjQLgvmdRjrQrD9x02qb2J/rH79tnd
	zLHBC36Ll+sL+8WYLKdURI=
X-Received: by 2002:a05:690c:442:b0:8b4:f1a7:4190 with SMTP id 00721157ae682-8b660dd2e3amr33272647b3.104.1796612960970;
        Sun, 06 Dec 2026 19:09:20 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm40568167b3.8.2026.12.06.19.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:19 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:16 -0800
Message-ID: <c44f2a374ab682b8f4488b3c0a33c383f783f344.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/6] mm/slab: Enable SLAB_FREELIST_HARDENED by default
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 9efg9mfsosqafmbnwbzwbdwsr8oaoagz
X-Rspam-User:
X-Rspamd-Queue-Id: D75761C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796612961-78382
X-HE-Meta: U2FsdGVkX1/TFNXZysWYqDh41UxxdoXbIpMyfWggzkOnh6etVCBzkFdgn6VppYsQveMWv4ixidi8KgHhL5dP0za70ltWNCIiHe2HeKlq0tydB/xMPucpe6W6TwM5J5SSBXRNoRL7QeXbpG2yzJTWMpyhsQX8OzUVIGJkXNK9bkIzJwXaAwtXZ9r9lAgeUMiCMRo9aSWvkFVobo1hOaSDgBXItGPI3d+yMw9qn7drE7o1qPy5G/tQS7ghMAoy/93mqmwmzQAI9qsyYllqv4V5Mg5efmrUdEEOA/11bgmTZKr8ApNVUh9SBt4zZSr0kHruDB9NWh5DprPqyhh5ZeMe9pfg3ClfinoajIkxQSNbznTE2P+Fxmcudxbumn4+KwmzfSU9QfWtkBzMPs4Lbir94JjcLX7vfTOPWofEyWcwXHhqFXsTfe6VbqilgyZqB0dnwNIOmyoXrSK41EdiOORoqbsuFO2Vx0Nebl0mTGe9NwGe/n6cLO7rhi14XM6RU9fpQPRkYDEvEljiurOsHEnLBacU43VOhTGYBTTul26CKCbfHulQVOJnXCok2ORAskFQW6S70CFCiAkRyh/f1L2ADyqAiWVbBTbcuD9Uwa5skBxGhKVcIrCH7RJl52+h/0Di/MqbkL0hVEISNaVqBPAxv9E111alyIAwyrpp023v19bnGt/aRqZNHSFD/0A3k6IEswPL8NsGljxMbNI5yzDEc5YU63xrMm1lyJnW09XRVeLrXp1O50ewRwVZFCQTe9/3TQj9fX6QR5U/0YwqLTWFRNa5sbtC66pqSM7jj/hd4klTLBwWHHoHMqPLJkQfqdXq5l3VEBoNIhiIJzWO1JdCJaHaLJ0M8Exu5lfHyifj/ZLFPnn6aGVi3vdFyD5xr9czAmdLR8TWOz1jZgvzh1kSn3uagR+Ih6ayjs/TBpuHb4Fh2gjCLzkf2mZYEkHxfhRH+6jlusSPAWS3rUmDFcZ
 y7z09fYr
 FGHL9us5pCVp4SI5Kc1xWBRi3F09/0ffPp2IEwg456o1dULCTT+vTHHaTHJRPASFdhWTSmiuG/f8DD+sfLZHASDW6VSrsD4pFbeL6xfealI/iZbbi5tNofDcfNVYCmVX2n7BwdrUmIdqiJOhJflPbsCrHxDSgtea7Idif2uWkdy6bq+aW3OD0hRQPJnFZbrJdqkn6WWO/Zk6T26q6/VVaxOHqGEeoK/UnazmEz7sfBpAwHyEU1+7i8bkJZKn3EhJwLnd1E5QSxjxBGwUYsTI/HUpFj5JvndS8IG9RJA0bBo3g2WyXV8hcXvN8AMjUxErio8zE7R9IOWDuj8oflMgp80/JBqEpQbsE8ATOa1X67gU3CBYDQ0EUG/7p9BjnjvEylwix3tE0Dn9EV8A42Jz+bHZ07qOXYQj4OPbvJ/TlaZB/PWgxAjvZdyUcTHpZQG/zEpqzqIHSMHgP9rfosmsUhg0K8QXJIFT9xn5ROk149KPVMEgz3ZHF1cat8lzSUKYf6geWcM1IIxYtgZXIDXsgVJqLIcZs23/f8Mslv7pm0MFJ/aUmeWbfF6JG4NgiiMW4K1jqiBJDx1gCC4qdZ4IMVM4EhglPz6zsCwUpC9Dw9wfaPNxpqPWNl6LDwFuJrNvJ+TLoHHWBYOITgZ7XCY+4g69Ys87YtRiZfZri7Mi1cCi6nUsF/kmUeXZ1QHPJxeB5XHQc/TptcqtzjdOYOMscXGZa6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SLAB_FREELIST_HARDENED obfuscates the free pointers stored in free
objects, and catches naive double frees and frees to the wrong cache.
Most distros already enable it, and with sheaves its cost is small,
since the per-cpu fast paths don't touch freelists. Measurements also
show this quite clearly [1][2].

So let's just enable it by default. SLAB_BUCKETS defaults to
SLAB_FREELIST_HARDENED, so it's now enabled by default too.

SLUB_TINY doesn't rule SLAB_FREELIST_HARDENED out any more, but configs
which set SLUB_TINY are still aimed at the smallest systems, so keep it
off by default for those.

Link: https://lore.kernel.org/all/auITixAJMfLtfa7i@chrisdown.name/ [1]
Link: https://lore.kernel.org/all/179312451613.474906.1475329637924619088@kernel.org/ [2]
Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ec91a4cc6c83..c4e62ed40b13 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -208,6 +208,7 @@ config SLAB_FREELIST_RANDOM
 
 config SLAB_FREELIST_HARDENED
 	bool "Harden slab freelist metadata"
+	default y if !SLUB_TINY
 	help
 	  Many kernel heap attacks try to target slab cache metadata and
 	  other infrastructure. This options makes minor performance
-- 
2.56.1


