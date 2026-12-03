Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62CEE606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O4HPgqYf
Received: by kanga.kvack.org (Postfix)
	id 876806B05B2; Thu,  3 Dec 2026 03:18:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 827CE6B05B3; Thu,  3 Dec 2026 03:18:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 765696B05B8; Thu,  3 Dec 2026 03:18:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C43246B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:18:17 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6B1041A058A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:18:17 +0000 (UTC)
X-FDA: 85501969434.08.0AADE8B
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf16.hostedemail.com (Postfix) with ESMTP id 765CC18000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:18:15 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=O4HPgqYf;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf16.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796285895;
	b=BgFS3zk784hcFd0eGXJtAXtJyI0cg7lDT8o8Rfll0eXJRB/f1iK6uyhOHidc5ndvbTg+ga
	emWekQHV8S+JMYWOhbOcm18ZoaV+SW7XgIaHWvYCIIcmaX5GW80znpzCT1kmSZ2B+NgVqR
	1CTY39B5WWLI4TM7PPATTEct9igIXE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796285895;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=sSgRyA6BsraFky6s6aaq6MMHk7fgtUOlYiTIe9mmVpI=;
	b=Rv2UYAN7cqM5H0PM/M3z8txy1rD/m1B1cQl3WNUogQnl5wD5D0Jl2m/WTX9cBtibXTkRf+
	l7z6pQUrhkQhsy+lCVVZHxiNPsycElXXe4J+uD57XjepFea7IKwUP+bpN44+hNi8aqSosl
	kLU0/OM1jza+YCAGIqKCl9HGaaXF18k=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=O4HPgqYf;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf16.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso130620825e9.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 00:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796285894; x=1796890694; darn=kvack.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSgRyA6BsraFky6s6aaq6MMHk7fgtUOlYiTIe9mmVpI=;
        b=O4HPgqYfKQpA5alwflYzgJfclsEPR15ogBlJcMM5SgPpYB5BIWSTNLVPDVlCv+jWGu
         mvakPBNXj/FFiu5K5cb2amK6LCfdyhinfNV3oegdHXuUVCh6a73DA/pf5lF7W/dUeqYZ
         R5J1q1tz72Z+fTV93bfvh5Yl6YZLHjPLibgsbgkixHK6Ox00TKzhIzd+Kjtu4qyScUaz
         VZ/kWsoE322FLx/tcLqTTcEqmCz5tSN9GmVruFu2qDZX3DVqJv1PjLq95oiQAd9TMk+9
         u0xuaNUCN4MDoHZo+TWomVOZE6OTcNAjvJSnfT+JTGA7Z3xQYC83ohGBFYb5uugoj7Tt
         XV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285894; x=1796890694;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSgRyA6BsraFky6s6aaq6MMHk7fgtUOlYiTIe9mmVpI=;
        b=Qx7hTxzFkMr3KD6nZoswF1T0wHz74Qt8kQJQW6kwNyPN41VzwBH1mRYv0riQPuPm+Y
         i+FA41J7JA/3HwXnji0q8uw0ngY8zMomunlUOFBIwG9nqBHZ0Uhy5Exr3TlSHOB/0DVg
         hbmTC0813u7e5lwvXKiV8+3EcBkxDlyV2Ija2wRZ7lq9iKI9VTIqojH6GfrsM9PuSGxs
         zWB4H9uXocHLxIuHxbqSNu3sVXMZmVhV9hczN3A5lp9WFQznTqmLR4rZazPS3XxrjFw7
         iGTeqKTv12O0GvwyOt45Mqtuajfno9TMinKxGTdI3Nk5XCIpDnK7EI4U7y2P5IRhiE1E
         H4ng==
X-Gm-Message-State: APuU4Z9kIj6wlWGM8a7wuEvBqxAKk8aZ7EI78wEG68lq++u4BPiEROCf
	HRXBKnmaNi1Gl72sl9PU0YSInxD9VJ/yJijYwTSHFzePGKWBEQYN2EOZS2lnMeNZ2wqAjz6R3R3
	P/TwkdAA=
X-Gm-Gg: AZFdTZeoDc04dg63KAIxR77fJ9zmKADvXknDzH8Mll4YpfPZlb5gLeIFQzOChm1+X6S
	UN0ax/l7ym8uAMwhnOXhSUkAbYhNg4WhWc9lIyfbS/D3/ncCuzbvnXAJlMvBfFQRW/+12KS7R63
	gtLC4plUBklCR/axXBeGmMeX1AHPV53HIhfJUaWuosUE5CPhPyeNbrHSUhP46/6a9hnbn3BkB6C
	bcSPnEmJBL4a1xvcPO4tWlARNkppisT5pv8WTM4Vr+t+TiVXjysS2ws9t2PtPApK2alBumDtlIF
	ZJWASZgxH0FSneN4dJx7fGTZMmdfBCKFl7+FHNE0I/TbpnmUM0CWVL/m3ScyYThoRzhhUnvBZ9H
	8wj6Oiw4PtxcGBoLC2ipCclEchRtMOfIsGlLF5ivFzVgX09aTff9ZzChuLuRmmo1RKeIw98t4Ij
	39O/+8s1Jv+5rvQlbqyebhVtSd77NhXqad7M0J6jLbqKq+JbJzYTHcQmvrZnET7VwVzsMTSF/Kz
	w6pssrnzZyr1nvsq4x83waaZXucQg47tmI+x5WQTmkLUo3SM5k5eN4kruSo/E7umUvFXfaa1Guw
	JgeNyr+GcD20KFaNbPXBKvn5BQ75auVsjuLdFRxd2raKPbj2t19drvaTc0DmoKI=
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr168436365e9.1.1796285893864;
        Thu, 03 Dec 2026 00:18:13 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm835743525e9.1.2026.12.03.00.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:18:13 -0800 (PST)
Date: Thu, 3 Dec 2026 09:18:12 +0100
From: Michal Hocko <mhocko@suse.com>
To: linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeelb@google.com>,
	LKML <linux-kernel@vger.kernel.org>
Subject: ANNOUNCEMENT: memcg changes will be routed through a dedicated git
 tree after 7.4
Message-ID: <axElxOlX-36DW-nn@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: jqz36zawujpzwf3dt1xp86wzukhaqkem
X-Rspamd-Queue-Id: 765CC18000F
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796285895-273378
X-HE-Meta: U2FsdGVkX1/928q5zJrAHLPSGSavtsVBh1viAsRH2naD0RB/UD52QrmCUCh4oxepX6Gb1bGnpKVneC1U2NvT62J964eXwoF2kk3sX4RA2x0ZwXaowgTF96QQUtIBbk7jqRzzdvIgFHksLddK8qbG5Sc/4bUqxpR3cxULjtmB1DkzXWwqF79v/36Iw822HPUPi+4oQcU6w/trROhHqybB/Dq4kxyC43q5hGJi/Q+HUisQg86lnQsQTsLWK2urYr5t1WeKIC9mFaRzXG4hAp4HHvoCu0qhDIcthCIJwfzPfvKWmk879Pz25vC+yT09pLYOj6dIdXHQAyfri8c6kAyirLaRB9zLhrxPxvqJBPCZhAEN/Z9nriJVFWrDRL0qH2xchkZvass9ZtPmvWYeyhL6B7tn3OQpOOS3M3/UEWR1yzXiBRl8QNGz+IVAnMpkIqxQlsA7Nv8R6pHNSGO6yRPWxi/ekaPM/0c5MYREYTINrlq/h+vUx2xxZUpJeN56YYYn3itLF0Ckp9nEaMlk7OAL89uuu4uQgafJ5GHtfkG9tEuqi754bkF08aHdInKRdKDNiV7goy+tL2qy/VMxseypHjM6ChCN7sckvMj5jS7K0oPVe/H7HWj/aUwYC0yX6pamExfw1txSglx7UxjhnXTbvKNmDgoWmDpz06Upu5hYV3lyj2uSkTl8DpTog1UhiMG1PttwaHgcg+DkzwDXUX3LjOiLjFAUWGz/Otkc+++SSCOL4tl8Nn5ZzjONnv88LXiEf9PoZbNUGeorvYvoaiDdWewBSnGZiU2RtuoaxfXvXIXw/x5fArzoVgmxZcSeEVAy3n4eegrBCikTqWjNxCcHiaJWqFcUA/rqco6mJEvHUiY/fz7kSZ83N9m6wLUbMynx4KlspzLouADa50/JKirVoyX1jjjYo5LaoQSS4mq5mctZo6KgVruDxGSNTwh+R9LUjjSjDsBQplHNQU8nEPP
 e6dl6rEZ
 4zaEuPHt+gL9ifYLdW8sJHducSEVaM0gRscP6h0IJx5SHtqa5gjKvVly2F4IoovVzNDmJsOl7LmPmzbfJ2K/xK1LpDbfPzE02qRkuFkdfEJbkLNP9ZyPpLCDrXOZTsrqHHp/rdR3ZGfGXOd9mpcY8tey2vKT402oShkMojivTbvJWyGDFUVexjaNVU3i75XwSl9C5EpsqedLC80seuNBnMhSqrwSnzAUwceHIiqUkdZM9Jxw/lwNUKT+cdXLYG6OooURn2GHP2dkkHdzB0sJx3BOkQLbYuVhqfbjgNsOUFvjX7O7Uvy43n+aVD2UNayaq5uJNKN042TwCnxIRGkqFEU2hL8QW+z5LgTYwaXZwoCgPCI00uM7OCld5tNFaZu6LIRiA1xz6od/ImoW5428TbzTQHPwCAmcrEyZviNAG4z5dzwH+acWzg2DE9NT+fRqUwMZq+sI9hJI2RdvckPcdmbBGnVyZv0R0oXk+4E+PzNNZs72Bfv78jqopHD5XWEMVuDB3IcBHNDffQGQM6/4BubkXe2me8khCjhNWD84tadptpdS/dmARQpoGstwUaHNzDSxaVW5VEdxmVUbYgRHYCE8uwY1l6CyjAA8K0kXfzLOQqjngb5HTx11Ta9wVqC9+ePlmAaiD74sEUVBwZtctdiBIisAbdC9bvcGR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,
let me announce that memcg related changes (those that are covered by
"CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
entries) will be maintained through a dedicated git tree and all the
changes later pushed through David's MM git tree.

I will send the following change in a later 7.4 rc phase so that it gets
in through in 7.5 merge window. We will start collecting fixes for 7.5
and new features for 7.6.

diff --git a/MAINTAINERS b/MAINTAINERS
index 056408bc086e..3803c79285d4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
 F:	Documentation/admin-guide/cgroup-v1/memory.rst
 F:	include/linux/memcontrol.h
 F:	include/linux/page_counter.h

On behalf of memcg maintainers
Michal Hocko

