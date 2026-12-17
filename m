Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D517D606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Dl9k45lq
Received: by kanga.kvack.org (Postfix)
	id A07216B05B9; Thu, 17 Dec 2026 11:51:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A00B6B05BA; Thu, 17 Dec 2026 11:51:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B68D6B05BB; Thu, 17 Dec 2026 11:51:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 663C66B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:51:23 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EF78F4034B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:51:22 +0000 (UTC)
X-FDA: 85554065604.05.97DA24A
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7162F120006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:51:20 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Dl9k45lq;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797526281;
	b=ZfCNZGP9BA13GqfE2FOV4t7ke11sxDP5oJSbu3QngiyTruk7l+Cgvqu9GbQZGr6TtmhrP5
	FuxW4eTjQVcA07EW/3MQ+lAEauvnk8sblEelZa4VoP4tS6b5kYJi9qYaz7JhDHQW/kbp6Z
	f7aNIiUBYLGxkd72o05jDPz5/k7xAeo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797526281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
	b=5ytzLBwM+VqftA4AzDQIOzGaVwv+K1xIcZrw6xgvAgrmzICCFZ5mX1E/HC4kbU3aNKTVxz
	dcMlPMLMf1fi4ptmtIFMw3mri2YYKXx6IJByAUlALaZnBXgA9ZC86S0XE9yzw6nhSSTjwa
	JD4xImaXQn53iPQlaSah2EIhq1URqx0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Dl9k45lq;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c96db5e9aso97177185a.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526279; x=1798131079; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
        b=Dl9k45lqWgCgETl3VSz3DnMdHXbCMcIqSBU0HkFdYV8QHvG0psEIl1p4nQM+9gbSEg
         M/eh2gBUvMyPxS6Si+Ha4JWSi/7SFbV8fhcjstH0+nudQDgNONvFz0J/s19eeWw70Pe7
         gXBZK2lXxqb99Y2MgR1vFD3xk6W3JMa/m6aEP4UuEyarJjQoPhpIcxk2EmoZYCkNC5lM
         GwLA0biwo3SuFVldCejhVSxPnhVGHiniAcquOwND0NrrNX9sEq2Oo4CiGrNeuKFE+5is
         NdmKSLQyHy2ZUAPZPD1VD+s81biXz8MN+lKuSwPNitewUHVWM1deGDzJSbfrE8mBonZE
         /BMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526279; x=1798131079;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
        b=efuxEkBnBwvxYG9xcHULmzLhgIYXle8J1vV1yb+KFt0LxssY3ITM/D6PPhvxy2kjX3
         ARejzdhOaemKNiQIcDYb8c0Iuj+Z0dlb4X5roqgGdgMz0mQIZ5Q+HRHZR1AVdgQxmc4h
         pN4V2S4d/Tns+HHqCB32F19ovWJkI4RSre1ufS5zyuwGkNvWw7FViJgDc/ZWPS4kukPi
         UGQU1UP/4l87171l1coFldCVhn069FFNFWHAovA7h4jkSvPi7CmqGa52lyrOICy+mP4S
         VAAV+/RJSj6neX9ZcaCbbnIVF2WYB8nxeT1zc5QrGS9sCsAm8Wt+B5lvPgoDrb1BP44k
         HCNA==
X-Forwarded-Encrypted: i=1; AL+hErGy0J5wzjBXTKlIfHr9MriLXn7fwiJ1AfN0pmlAZMpF6zK4EQU3O1hrlPPG4W3LolMIbmjyF8uELw==@kvack.org
X-Gm-Message-State: AB4q+uH2XJy6za7Lm6LOYL7e0gBPbFLLHSmSTHXfsE22pTmz2cUBYqvX
	6qDrIorlGF7G5gkEgrs7/4RvSwjJUv3ZaZS8bq8rqtjyeU6LUrbQYzn/cI4GsKXWCM8=
X-Gm-Gg: AZFdTZf1HEh4xUvRcAwahwX4k/IMgLBCjv1QMKj62QLWNoMlfXw57hy3c5axBPdHnw3
	oJ8AtZgPybJMErOOSt4AMl5vZmx8qi/hf4FaOs0SSaOIQ2u3DX+RJ2dwVwI6ZmLAjEdYNOQzPx7
	GfwwQf4RSpcatg4okf1p0b/DbVYZvAgh/jdPoZxJMlXZ6nDhYGfRc6oxKd/KNHfx7EF09gxxU8I
	FJtKAvogQvBSe2hARDGoRlRoEZaXmfM0hv5JP7FRLhA6faxJ100eGrmLKwgEWNukf50vLjw6vGt
	9alsROgwBz8e3xFagp++F5Q8D27WEWUwhp8UBpcVLzWJejU/pUPz+LunzRdJxMPMuXCJLN78604
	BlUSoEeJxR3ggnsEVlyZiFvE53p6snuN7s+a2/dLIUV2Tx8WvlzS6VtxxusbsiAs5ly3l7wpUnq
	vT61cAHdHBzy1ncuzGNbheN7A7BpC0hMpEfqS+hyMYDDiMVXqRKpJrnxYmDcgmCYm1HlIUDRwTZ
	ZHTknwW+tqRgIATtU/rRtJ+G/jOc80DL9XhYELOBoPlteByTtrqib239hPOYI6/jlKwhGrrS6PV
	YyYdOcv2LhHeMQrDsJC5ZkXbLigkWCNC6M0ZUFP3oeQNSaUt4WmmdNtFA1lwP4BJ721iV4/BXnB
	pjv7qyX39W55/zrdiQhjlv8ISqWod
X-Received: by 2002:a05:620a:5408:20b0:949:a71b:ec68 with SMTP id af79cd13be357-94f0f41e562mr327448285a.3.1797526279442;
        Thu, 17 Dec 2026 08:51:19 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb7718fsm454219985a.29.2026.12.17.08.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:51:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261217124932.500509-14-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
 <20261217124932.500509-14-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 11:51:18 -0500
Message-Id: <179752627825.2329398.1424373411132672183.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: at17tjkstuza3cb6dscrczzof7unerps
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7162F120006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797526280-173441
X-HE-Meta: U2FsdGVkX1+r+1D0/B/HdjdZMY9Erm4qEJSYt+2Xe8jIwH1Fq2c8PI5PU+ktH04y01IoC1tSG9n4NhKGQwK4FR5ywvYcJXBEFny5EzuNbOZ8xJBQUFRZV9WrxdpU04K7PNSbVxdmXVr5hBYQr9DXWCUbbJ9RPmZLSUJgekpelFze51YDe2foXNV8Ov9HHrIo+zKh7ZhakuDNzctwwLRkDEjZB0zM9MZbaz+owCigi78o/SXJN9NuWqV5b1xd+A9dxUv7jhFtqeIs/ZWmKbUcbV4RJqlE5QLgQHUgKcMbFGKKquVR36SMbdbCFvtw7gsa+cNSrC5H7Seq6m/5Yg03E30jUPhyZvDsOpon6CrE9qc0nvfrnAmwXCQsoXgBt7uCaRnB1edNX21u7TQnJZ6mGxaHqoOJ3usqYnC+lha0ziBduh1P2iOr8tEijV3BkyQ7Y16L9O+XoraBMIfFW0Jnt2dYqbVBt4uSGVA3DAq1LyIsobWD9ZPwiDgCK3HP/0bv9H98vCA8BPyTdGO0GGvKyWknVh8SivkqFyvVRGIUnRoI04Kmv4glzr3Sh+FTh+T+fyMYeXpyXowjFHL7XtBUuII+7kD7cnONeGDaohMcmHGOVCu4me/MrPBL70/Aj0TaKOWz04Jo6F+RPUa0o79tNuC3gd6Cz/FmtkSv4yPenzApMkBouQVW4xcHoAKBHx0js5CVAVQrMEtJaE/61Ar4ZdYjy8DtAhaxiiZC3mCplEVAt4SLzvRZAS7MgGk11GNxK/h8Cqwpsl6zP9SLicV115sRWZFL5hkmj3A3hvWDQ3qShfPrgaZG+0CiJR95gFxaQO5OKS/WK+yhjjouWjZY00goljQ2uYJtP2SZxyT4K8jNop5lHMDxVnXK6wsGTJEOK63FETTI3U8laEBKMl2DR9CuTzJ/2XvxZjT8WFoCHtPeZ2QydrX/ptbQbyZC3rOJ3w1YGFPUeZ5Jt3KAUOu
 31NeyuR0
 /T97qgY/zX8JhzH0t5QyGySEsUookIkvJFtlB5PS0R8ZYrl/sgLYRk4N6fxZhXindTKMzT536XnlxnA/mhIdMx0aKjqeDIkxHiE1XwxxRZYKhdAUWEIEYr4VpEAy9c4FDFnY4vT8MIJgTdCIZv5Ohqh+EgVdpHOG5AYenEWz0vrSN53rrs9hviyPTb4BHAbh+3OYH1ULHVd3Bpx2m6vCpqTfwi7GFfuZAvlMRzugVqkulMSOwe+lfyxjsj++GmsNezstYqCUggAh0HiEblM+RBsBRsq8FeD96FIpix//6zKTg34Gm2L7HmIQ1mOdiPwZMEnEymyfwKi4TxhoSVt9cjOGtLcN1EkUlpAdIHnUtt6eYZvutO78vAVAas/pIS+UTOy26DVbn7DbLZET1QLGKIJZzxegcCB9QhPgQDTzcP870AZBXwg4TtxYNy8a9DmwE7bCKRdjHAycl44ygtpvBGjo5NLvjK3quhmNHBJgYtyYkQlkvz21/7l9eg7RXq5zb3iXMbYYhWehpXdVD8/73V8A6XNRGcMVycnNaAzOrMNl8QbK2Xn8Do7rqeDN9pbcBHfgdyyXtpFIe8nuNPq8B+tgQmU7vdWH74xKPcVS9HMFi/beLJcsAW5eFlIqtPeNjr7P9cfIH5Xy9L8O4snU7CmjrTJj9zGQW7sEgLDhh4j9+qbs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 05:25 -0800, Joshua Hahn wrote:
> > Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl store.
> > The test needs a single mode value, not ordering against another field.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147052ca
> > Fixes: 33024536bafd ("memory tiering: hot page selection with hint page fault latency")
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> Not to be all "this isn't caused by your patch but I found
> another bug"... but  I did run into the same data race in
> folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
> warning as well. Maybe we can fold that into here as well?
> 

I'll see about adding another patch if i can reproduce, unless you
already have one?

Thanks!

-- 
Gregory Price (Meta) <gourry@gourry.net>

