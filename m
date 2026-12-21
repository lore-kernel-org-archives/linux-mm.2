Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AF3F606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=behrMzUp
Received: by kanga.kvack.org (Postfix)
	id 90DB26B05B8; Mon, 21 Dec 2026 09:43:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8971F6B05B9; Mon, 21 Dec 2026 09:43:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D53F6B05BA; Mon, 21 Dec 2026 09:43:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 536C46B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:43:05 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BCE4481536
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:43:04 +0000 (UTC)
X-FDA: 85568257488.26.3FFB94C
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf16.hostedemail.com (Postfix) with ESMTP id E3D40180004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:43:02 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=behrMzUp;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797864183;
	b=So11igez2HmfVzDBHtpAZNFzCMxp0OJBFOjUz4Dvtsg0NHBeuqgFBGVtVpUjMMlJrKY3kQ
	7HdogcJRLb4fT4zAVkP7e5NJ2ilxnLSSOP/5mxOalL9Q125uC6Sr14I6OdMLWSJeoyGJeX
	dP/xZw4V1VTLAac6j7r7VqLgbDDbKB4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797864183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cHDhrjlD1+iuDtWPCm/8hN/yGe891DPmDaMYkjisv7U=;
	b=eYbBZPW2icgZIS4I3Cwm82ORBT0aWDnXHHu3eX47JzkXlUK7+/jRp+jGhPku16gknbPACQ
	s1f/V6Lt4iQ1ELo4vXLzeWL4uCwUfa++b/o3D8MwVleCtxJMtW4PkV8NLUIrjJ61zWHBrH
	uC4t8BHg9tWHC2lSygSPtmDovCTmHoQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=behrMzUp;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff4679153so279011f8f.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864182; x=1798468982; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cHDhrjlD1+iuDtWPCm/8hN/yGe891DPmDaMYkjisv7U=;
        b=behrMzUpLEFZYRRhZ2gZPBIdjJbUZ+ItAbMqHU8mu50JUyk4sfA36/Pgqp4vAfWd4u
         YSAk6TJLu10gtbfvELfcFOiGuSWu4wZNdTvV8mYLoCXBLj1YB356OIgfOvvOWgBvjCgz
         QgA+vstASikVJcGi19vWxtRnZn3iVwyWakqN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864182; x=1798468982;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHDhrjlD1+iuDtWPCm/8hN/yGe891DPmDaMYkjisv7U=;
        b=Vp9rORlmuWMBPykqgOEdbru7b/RPtMFelcRnUdHbZBHXApTE6DPDomwo9IwYxoURxQ
         Z+R9ymXlTuhnz2dYY3opfvozaEZ9VPj97ww76Lbw7HGotUXKdQRNPnevWT3YwN90bb4F
         2S0X1pvO1nEcZqIee00VdKqYrDksxNqSx/a+CTG65OI5+DVYmokg1p8/8yPzAwmUXFJ8
         BNFPvCIqeR7H7qOYLbjuyshEQvwi1EjXojohJAtGwye0yJhtKAcnfMuLqZjCQiHWRrnw
         X+ID+YRdJ6MRQRcJoeYCmpQQIAf0JBg0BUXvVkJ2hzMwcrqt4U4JoJWYBYHzIaqasKyW
         UKDA==
X-Forwarded-Encrypted: i=1; AL+hErFO0Ju1JIfwuM4Yph81KucjmzvSLRoaxSgIFn4+uz9UPHfG4dgqFw8p+MRW8/AeDe1uueXG+nUWIg==@kvack.org
X-Gm-Message-State: AB4q+uFp+mgBOVPO9zc3liBKO5KBW5c2gn7+HQBsoa3gyfExYbmSS8Iu
	S7QIDnJRIQRgLeAr9JI0LQs5mfetpFMRXP1OH72yANcXpAex1KQKH1LNfoOAFSblElk=
X-Gm-Gg: AZFdTZdschv9XuMshPxZ+POGFRUG0XuPLkdup7VQsrtkBsVybaNnTh+cDXP5DWfLJmj
	99Z8UjGMISaOUaDDJAncgLAESJSLiAOyAlU+csOLhUrbW5o6AjvXEYUXhtam8+baa+S/rM7lrvo
	QEYDefBcZv3hjfoYxO/1TxQq8zTf18b0vrunPtT9aCbUkoCxOFVdA2ca8nJXBbC0twdbvwCoMxg
	w82vhOonXA0lYSb/5sbh9CkgpRDc+eYRX+nLX5MEDLSQ8sOAICG53qVEfPtaiAdu8Mj5f+F2CSC
	r/Jv9ZzqC7KT3sp76fkpqULMVjlGEXYAEe220Dzn7h0lNZRx9xO34EX5AakMVF54gDhIU1lvuQr
	zBcOyzT7dW00NH0SDdvggJqgl2VEK8rj8pMkKboXgSWXDMjBYJ63DdhnfiodGISJ9z+dkZlBYTO
	sC1+p0e7hBq2sMdAMe0/MTYCNvTl+PNzNKz1e8e3uRrgO4c8o7J8hC7sa7C6yQbTX0FS2O1Ki93
	168/yEr4hFda5KmyHjOOzfj33aD0ljhz6LEE3vPyLxiRq5xK52L/FvmIESPzyfWHSr62sB2TZOW
	0ZlhUF0QhdBqewGY4MRG7KEj6/EJ/4/CUoJcUd1/mhWo3vQyXqj4k33PChUWJ3TDFqCf/YKHNBe
	fd2JlifBWyBjwN5jaKw+j3VtPAdoWTzcth6y1KjnicPO/lFM7J4CwFQox65cy5eFo2+pmfLFOV8
	7P5JkdbkR8f4HucNKMhMi9zUNb3ov2GmrpysVakXQiE7KmWdtRI88UuM+/zAgcMRzMYqcDyj7MW
	utNxHNzng==
X-Received: by 2002:a05:6000:25c2:b0:48e:2108:4d28 with SMTP id ffacd0b85a97d-4eee32f1be0mr11354614f8f.13.1797864181579;
        Mon, 21 Dec 2026 06:43:01 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm17610551f8f.4.2026.12.21.06.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:43:01 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:59 +0000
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
Subject: Re: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayk68zHSn2_-iu7d@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
 <sashiko-outbox-276319@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-276319@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E3D40180004
X-Rspam-User:
X-Stat-Signature: 9iwrya716xi8weokqbgh9tgdr6fyjz6e
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797864182-774963
X-HE-Meta: U2FsdGVkX1/MhcjVSeL2NEhEJwhOO7kE6/YBbd0TL9FeuDXZd8ftDvcPdmsklo4X93pa1UcRrU4ha3ihW4nlPnnQlcywpkvUbDD8oF0cPtPWuc1+oBXZ7zUimgxD71mP1MQChubMmdbWUZ4GznWwFincIlUv8Lf+4/bdPILyb7u7Ir93ckpFzaHwXtCd92m3Sz0/CIIRxCsxUW2zK+z14tjf6VT34CBCGb8IWOcK4FPC9OuaPkwiVPI0MD9X9FeGJeuiA6sFsZn77TLVqVqrnBum3upcnXWXD/vuwUnlgI8mekKB2PevYPB8hnj/JqoO8DWXYEIcaZpmBKcIfln/aLvo5rHSmrp0N9iQeLhh4c16hc4koUWkVpC7Q3mPjRsWhEO2uCBNdIGx98lRLTVq6djp259YyVSzDGf56yBC4sKhCqlMGFdGAHDrD6e/GaR3hG3Xvgn6dICNCXtTjvsg4Cj4lKZEu5jDw9sHYoJntqdRj3aOyagEUWGcIhFB+iB/p0fvPhGs7ZoaW8gVoNyIGWaZNM/g2XrjmZ+2ZeHW4TCbTHN6cOGj7rVzCQ8QxxteWxL0VLHhnsQekzwdltMBGvY5Z9BENfrqR66CG7+aWHoCkVIhltCPOp0lsNtw0lN1iI9jyYpN3JS/FxRcrzhdhmu0dJE4TVBLqVDSsfxOqSsZoxtYqOK0HqCXnHSpvVzjGRLTMMKjewH/9a5p6Kl2mVt1M6DtTOy6YKYdQPo+AKxB/tmnCBhyQl4YAUcYo+qQkokIGiy+Lsz92G6Bdnw0VTr64Fgr9gZZW2IquXLcQld7Fw3EvcpA1t+OXSrgCAZTjIi11FtMn2CsJyu+fEPbWwFD9xUHKFORsrFjEmol9FHWSNiviFX89+FSUPgO5bFc3Us/Yd+4KkZvBzZS0s5PzOScT15Vx+oQO3k486hP+8KZ0aR2FG9cdmxYTh3R80FnfIi1XW/I/lBWKM7jQsr
 HAWoAjzB
 lZaGZu+GX0KYuyQAbaKhXh8xd1qCvi/xdomLzz1pmisv4stj0liyXg7XPxhjcwtAXqEXoCMDAort8CHao8YfVKd+FifxvgBDxGLMakDA/sLdDpIlQSnDZg7VpnnpN7NkW0X5RafvkIhD9A9BFmh2YBZ1zS0c6tMo9n2g/LbCS5C2oEMaXeeiMwU4SJXB3M/WhzMZnh7ZHZRinMwuQr4ODrRho2apLifpYJMTRbJ4AklCxqIGd4G3fx4DCBLK0+R23IxhtemdKJmz+gnjJD7Y39OUxqI6R2lSZz64QbGORpODLxBQZvMJcRPrmWF+zL0P+hzJR4KBXHSZ+XDQu8hlb4rSuLRhQhdiEEZKWloH1t0alR7eECCnlcS7L9ugIRTyOHiaNqMAQdNkbrnDMYA17Er6UUc5Bi+8NZRLaynHHw2iFWyFZEPudqiRhOhzz/3t8VSpUQKtah4LjY/T+70YQ48iNJ+u4oyKOWEEqzzbmiIY60lFkJmaY8sw+b6Tw85GpaiuJLKPb85lPCemqVtDX2bWP/Fq4rm45nDJ1isSqJiTFacFUizPQ2r2u/+fqwsi5bTklUQ7xtvEtrQXknM3ei7WOxPvnMaBRKUCgmAVuQy4eysxJfKtqbsTS0+SIhJCeZs+jTCr+kQbwL9osHt1nPIsiUdY6xxV9uGVnWQ04g8qZzXcWeYGjbKWeE3pVe1daCkpEBg28JMjnAg+ykbrs7Kx6Pml9NwR/9HCd/lq4jPdCdS0aTx9Yl4CA3ZfK/wm9g+7lcgJCun7qsBbbnK/CItjjMXTUbt0gTvIp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Can returning MEMCG_LRU_YOUNG here cause severe contention on
>pgdat->memcg_lru.lock and wasted reclaim sweeps when all reclaimable
>cgroups on a node are below memory.low?

This is not really relevant, a memcg below memory.min already returns
MEMCG_LRU_YOUNG on each visit, so this is just parity and making the
semantics correct.

Before this patch memcgs were simply reclaimed on the second visit instead,
which is the entire point of the bug being fixed here.

