Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC823606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nmRhv4bo
Received: by kanga.kvack.org (Postfix)
	id 7E4456B05C2; Mon, 14 Dec 2026 03:35:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BAC16B05C3; Mon, 14 Dec 2026 03:35:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F8086B05C4; Mon, 14 Dec 2026 03:35:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4A2216B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:35:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E26E01C4291
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:35:46 +0000 (UTC)
X-FDA: 85541930292.23.8301B80
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf01.hostedemail.com (Postfix) with ESMTP id EC0924000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:35:44 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nmRhv4bo;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237345;
	b=g5ZSQ9zieiSBLQdT1J6hVpK/kQJErqGwXPxynQUQdSJKMETJZ8gdMzsvaMfyEu/wYe1p2+
	oTaLjwrEXqZgZDtzE4eyjKU6u/1/XNE9aGpEr+A0UDhWSt3A6eqiVD9i/feX9jtOCr75Hc
	NL/Eb+93la1HYhzKnytLuIQlYXoXgQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SPdGl8mhkZng54NPPNjUj1IJ2dqx40/UiVaKx99OGxc=;
	b=qQQ239nALNcKfOzbMh/Uoayf1RO1kJINZDdVojgxBddRQD3MHYkW9sJ1JE+ceZ8o9x6cKg
	uPXnRVS2VGDzPis47CNVz3rMKK9EBOiAqqK1/yeb9yMzrA7ydV5c6FQMtOSsJlPcKMgv1N
	tqX1wQD1N/tu6g3llf6p2SaG41QfvMY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nmRhv4bo;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so37335405e9.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797237344; x=1797842144; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPdGl8mhkZng54NPPNjUj1IJ2dqx40/UiVaKx99OGxc=;
        b=nmRhv4bo96H4hfpW/3zIovv+q5ZZ5C7soR238zLluSrjgpzOqhNx0crrTGIBYbKCHa
         J3BVlgSNHaHLzy/LYFuZDt7EyOgPCuTTrdGSLJkuW2xLwcmuElWpA5yoHRlpBLBGun+J
         RclRluKC7AeEuAC0RAmmtiAdA5Bl+zi7Z7sEk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237344; x=1797842144;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPdGl8mhkZng54NPPNjUj1IJ2dqx40/UiVaKx99OGxc=;
        b=y/klSUp8IpwPNOHImT6L2b1UrCxwNqMxndZlpm1ZDO23lMlzyL+898wedJxkXBrkyA
         ms0/Zc9Snbei4LVf/doPBlI4zipXKeeYItIxg+4OfWVE/jQqE4T8VsdWINgrInFuNB11
         /EnlY05DfUFgWGqMvlkZVW8UhpvuDEU+xJnoxDjX1nsVjDxxR3O1QWt0v4NHkYLJtTI+
         UiytFHcJo7GcXAa5E4JPAVUMq2EyGL5mAHhScK4UtAUcBFklw3slDCyoPTSD5HGVwdW5
         xyq9REsF+8VpMg6HKMFxWWT8ggOr1BaR12F8+hqoW+4deEkhQTCrwy7wfyjVkA0gP5qW
         2kUA==
X-Forwarded-Encrypted: i=1; AL+hErEPocbo66ysU2JV3Uufv/W9eckclfbMrvOp9PL07ITpqsZCYE60uu0TP+ag+q1jzTKPcEBehrzzhA==@kvack.org
X-Gm-Message-State: APuU4Z8Zug08hQZHWdjT//IqQxQ5B8v6Ml3vM6no3Ea7UilrGBH1U1kK
	wfJw4MquJBFRhQMZe0zD2zkHOjgE2UeIQ8i/2tIscl2buttvi5mpg85s+veJNmJPHmk=
X-Gm-Gg: AZFdTZfwlgitWS1TCa5wuqT34egJxQ8WuAP22uHdDgjZdAPiin3U5b+o5OLvLYPRcHo
	h8Fw7ZW0uE6CIBYNvH+o3wXdNT/7fP86cWJyAalsjxupT9lwW6zbF1OEcLlfD0ku9o6eCsC1fze
	Ko32EeyYafacgyhz6YpK7jhDEeB45psCuIptU4t7EGKIVM6DuXWhNI81ZfaeH//pqQ0HNo5AK5N
	XVJOj4fOaEZ1Rqu3u1uXzei+o+pU48MMQlaYmm/VRKVgIrzlw9SMCWr41agl8YHf8LO6tEGjCFK
	fKcVJiDRICUIs+1jYh9zZyWRXHQced3nPHhnCshUIMT+tn6iJtnFYQD5C0lsQ0wWpBvb/tRXLKy
	5Tby+r3TUTT3qN0WP4pCmf2bD3AY5Aosc1Ys4OBGLYRhZvhNJoDmH2p5T9E3FSRwlD0bi7CtVzi
	xGZy4DWdX5akBXVKtv33xBGaJuMcTgja7/+JfbuiYHBMt3e38ZX6dbxNdDS+XywqB9NcxKcme+a
	0Vjv+6anEyKkMsTop/yuNoovkdfy8mjZVXcg90MLynpVtsA2NrUzHGhsV4fzYWRZjzMBuLIvMeA
	uftaBCfBKYC6oDbWsIfrUc7R8DifeT/GHO+96mjkcbHgQIsJd/9WBc853L5u2tSExRaPJi5bC15
	N6zjUppe5lGO/VjcQoXKS8eGYNqYcdrvxxTEbHcmxUkvRdRhVP3yk8olB6AFR8PFBaMfWhzVN6I
	jMsSMUXTy47xq7kattvAKcFHg7Pp92mKmOVDok5FROh215R5osOd5dtWE=
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr93323895e9.35.1797237343700;
        Mon, 14 Dec 2026 00:35:43 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm76090475e9.4.2026.12.14.00.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:35:43 -0800 (PST)
Date: Mon, 14 Dec 2026 08:35:40 +0000
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Peter Xu <peterx@redhat.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH RFC] userfaultfd: drop the temporary hugetlb folio from
 UFFDIO_COPY
In-Reply-To: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
References: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
Message-ID: <ax-qXA2y6f-XFZZw@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: m947uyusb4dyuw63gzmyaxy61x7p7zop
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EC0924000A
X-HE-Tag: 1797237344-922645
X-HE-Meta: U2FsdGVkX18PlzXCjI26lb1CHolxrdQ4gS7PVu6HiifRDyr9pEPiin9TbfrbMGRV5Bb5bvh3f318ME1pQBP3v5Z5E1bb5bMVosElU+kEYxQCqdOZEcz5J2I9xwXUi3udR9GMtQrRGWiBiP30af8Iq8fIUL8pJZJievI739bRQ0PgyNCo0R+PPTp+4sEiMnUcHt/bL4G2qivHzawDt1wKWNaxCHZUY4be0FhodKuO13fjPGJNJBIS117/RltIYwlIutubc0QwuY/IA/w4Cx2kPOz8R3FUgpHKt+nJOXawgnn3WUdDxRbROzBWloKXDVwyVu+lCkcShV4+oFV41C5Z21JSKjDlv3DrHr0Rz3Nz24V6e2ZQWrDQejTEiU4ztYmix8IHrUyRRTa1/kYvkNkZMcZkV+PHpNhDYniD/2s2b9dKH+p9cOnt/xl9oV4R0r7/jgeMmmlq7YEOv9WdzR8mSAE7eUDN2+9wF3AEEVQWcl5zXD5dJsn8HusH95TSK0fVKiZ88BABdfRZITnRY+LgVQMIpmykapIkpD1zVX1i+nb7rinq8nuOVaPwLotiIT3wjsNXNGGk9Ub79quOtG27tDxnIkp2Y2yWati8/+jg+I2SGtTMc3RPB37wGyQR96rDoUgkpWlHvbDLr7WiLLlkyMjmGloLzMnNHxmGyzOmgCC/rWO+UIe2vAdp7w575iWtDWboA8wDCHs7zTCO+TYeLqYxt/Il6Cn9N97UMzXZsxOxriQX7qhCjij6IYiAlH2oGUBuxIWi+S9N//HFtMMtQ+wDK4bN7dVWFFZ/BtHB/ymlxL26AVqS4mig684N5XYd4DK/c1Jaxz+1qR+8I0FPfaJP2MvSRHSLc+nJv4wuMWW0L3chzZe9vwChPtUyYUR3/QxfjJlBNdDkVOZ1IVoKVUloIm7R+guRai4pSAh0EDhJAaya38zhRkDxDOElSEilqRFldeHMsrEpXLw8cid
 7JSVwhro
 BjT+JH8uPy+SR1QYA1QpOJh3she0hWo3sf1I0Fbrm0LjfNvZsPsLXMxZmGN9FEVnparWI1ZFeyd5rcOAcoque3DpQJTZBHpFiNPGHTTRqPfjq0bJu0iYVG7PSxFWIvchPejNHPDHj3KrVAsXOnxhD/97HTPQrL94r6AUCTwIIfJICRl1FGUvH6rZq22ROXsNNAQ+WT3Z4kY7qAzuuUJACcM0fOtmZ4tktSxYaMeAKK+e4fnOkFt5pSpX4d2sHf8iQRongFA23UxQMsPy3R42RN8pa9tWhOAYViOToagwYKUajg560Qerq6rNbHRqYY6oLglBV1quPIGlUAq3uRV7gADv4cQphuM0EcLPvRJ2mS+ivieiMOJhl19kNA+T+0dLs9UHmsNHS/gPxXN+I9uUyQ1kWt4Fu8EmvWR/nbx9gCjEJygKLTqKVsC+j6LtLTQ1vEm9cTRV38Ve0/+gATcK/RIDK/A4gwuCQQU/z6eTE07WYSNy3Vpo+4yy3xmck67e+/Xnjx63AYbdgNbtXSMCrs3j5mNnAjgIGKdzYEfke/a68ld+k9V3NyFQNdsxhjrITqHV+Up1TEz55HByeEFYyQ7Z4T7n3jMbM626VyGYmA/Wik39CD0PeHYYhSTQo1Ml9f2M9O4MPTR1qpBCXAwWpcVWWOyXA+fmyM6hg5ZURRPXSPt2nbOtg9cEkf4SUFFqTYSf7qbeU8lAAepNPeuT1H6uD3iswIHho7bfdvKe6+SBgDAc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport (Microsoft) writes:
>Instead of copying into a temporary folio, fault in the source with
>fault_in_readable() and retry the copy with page faults disabled.

I agree that this looks like the right direction.

The -ENOMEM isn't only for 1G pages, though. A 2M copy from a page cache
source in a memcg with memory.max=2M now fails every time, where before it
succeeded. That's a tight limit, so it doesn't change my view, but it may
be worth saying in the commit message.

> /*
>  * Can probably be eliminated, but still used by hugetlb_mfill_atomic_pte().
>  */
>-static struct folio *alloc_hugetlb_folio_vma(struct hstate *h,

This comment is stale and should go though.

I've reproduced the issue and this fixes it. So with that removed:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris

