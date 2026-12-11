Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F1B3606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rys+Gue7
Received: by kanga.kvack.org (Postfix)
	id 22EBA6B05CA; Fri, 11 Dec 2026 01:37:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DF0B6B05CB; Fri, 11 Dec 2026 01:37:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CDD86B05CC; Fri, 11 Dec 2026 01:37:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D4B6D6B05CA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:37:45 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7634B1C42F2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:37:44 +0000 (UTC)
X-FDA: 85530746448.06.5D25520
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7E16F140002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:37:42 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rys+Gue7;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796971062;
	b=vJinbrcHoKG+UHt77gz+3DD+nVNDlv3xA/8cjig2JaHUczoUGLXHiNFWoEEIsz8UrhaQ+v
	Rn2eWBz9gfywDZPKRnE1tqDwJb509Aten7geGc0NBOfhmnCc7eHhSbjIn0fTHMvtZzb3Qh
	z4wGTn0oHNN33N5LN1Y7u3ThC02ZOuU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796971062;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
	b=x2Q4XoSmL0MYDX2iVZwHSCduHJHVbz7OK03VkOrSYjtdOSw0AS77QXG4PAO9H86oPoDBEt
	k8uHGHYeKYokHXwH6u19LPT44O3JCV4SkUHx3rIzUrXG/CMcYYiguxJzA6ZVFNEILGn/cJ
	Ktf4GT4Qmn6RhNDxcPpvnRzUOkMdjGI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rys+Gue7;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-679a2b5fe87so513025d50.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796971061; x=1797575861; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=rys+Gue7ezxnwKmyysc4mzGnkSecx1cq2MT5UkYUoB3sPTLcgnyj+rY4xmuc9cWp6J
         xxYSonrbGnhYOOjliz0QmPYZEA58FLlAUXL4oLDApq56JslD+KhmTRwxEC+P4tmb9t4e
         Gt7NhGo0YC4z1B1zArQ8fOFrAtJ6qj0hjE27E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971061; x=1797575861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaMtTJcUGkWgQR1tzhsECrDGr8aPLjgOAHraA0l1xCI=;
        b=Yx6PqPkgPX7BA6XqLTCcDitJwDj4KKuSlCBESuhl6l9rZ0N6iMy5pmftUjoOGrIqE3
         26Pjom7pZeQiMckgRIz4U2XD4I10qqhg85ppPcsPY2gi6DrsxAS30sXVbw+vgaDV3+ej
         65roShcl16lffSlyhbWjgeybe7gu6sIvmXDK+wVYYltC0VyHLT98WHknsqmXWWKPgRhR
         Srw8A7rHnzsQX4VB0/+g7pC5GoMdqRA7+Qqmt6o8SG+OYUjeH6DATU717XWNopWxITyJ
         GOPLKG9JXYm2EhfE+hnHm4WLQ8kHhSoFLByeC4+bfBoq5K0C2NQL1gNA9MLZwJcyIYf9
         oTGw==
X-Forwarded-Encrypted: i=1; AL+hErFbQEbMpOmzFVcJgifGMYDqz6smKrGynCI9P9OOE++FMSyPdJkQnyFFW68hWUUT5UdKhefsd2/bLQ==@kvack.org
X-Gm-Message-State: APuU4Z8JGsP0XX2PC4yWLZhSixFCFNrIe8CcWl9r3M18m+vAapneMLEi
	bgKCkebC+GqbbcE7HaP0uQLjH8DlAgkKIu/uH+WOL+8gba6zYfxseZJJnzx6UyJsxeo=
X-Gm-Gg: AZFdTZeIoCOnCfX8woG+qqBlCXdi1RyXT0che2yjSoII8oy3fTCqrb8y08aaHiG6N+h
	/2BfDqCmX1O339f8FKDxOIIWXtWcKeU/w/3WzkwNUvz6ecOCOH3g2gFvgg0Y3FVsvRkvArQTlED
	wt9GrjkDWrl7mA6mZK+d7jE2OClDPjqitXvtgSlGTT0yS5m1+o8KG0O/4TCp0lrFU+TwOqBSwOG
	2/AB2xk8OSwd02EuB2t4nYF6KOC9A8vSYgbLpxOBLRJzg+KXqn1+O1FF9AWwja1KTPBs7ovotHN
	vHwbFjjYtuqeU1FkOnyOtxPkz8UpXu3tqghT0dAhja+FUlVY9IwbqYoICj8J0wVaijZVttiy/j9
	CeNb3sSgrKRqHO2gCecYzP275VvHCEHwTQVukik/HVmjIlgD25oxF/xmaMKZyL7lBzLztV5ilP7
	F/ZFzU99EsFAID/xwbjm/WS+F4Xzkq8v7SWwoE3CQ+JliuWJyBNKSQsdEK1pyGTTx1gJkIRBPk+
	q2f5MWy0sYC/hOQMnxNqrZfJ5Jx6aYvmLuW9B0tiqNt95hGF4J1XgRQXWkBcAwsOT5ctvwmQmjK
	c9fHIev7vnfg+38jnywA3q/xw8mr4UeUa547m3CxcEU+iWghML3Kj4UfaFVecgIiFFsAQwEJ9Ie
	cDmR2Rkp+EtIQTRK5ZmGRWJGAx0tpCgtSy1sUtFPX1JJHQxqkIqTEmhUEk4N68WeQEtTeLa+eml
	pDHYCKhn4B29Pg/INue7X6zTOLdn9LDW4uEQp4xJvePjPxDtXbLmWbs18zp9j0TrjiA9b4n5qf4
	MubIhjJGChnNrtGUdg=
X-Received: by 2002:a05:690e:47ca:20b0:67d:b729:eed3 with SMTP id 956f58d0204a3-68050124cd3mr598980d50.112.1796971061573;
        Thu, 10 Dec 2026 22:37:41 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebf3108sm6576397b3.35.2026.12.10.22.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:37:40 -0800 (PST)
Date: Fri, 11 Dec 2026 01:37:37 -0500
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Message-ID: <axuaMdk9dC_cDqoK@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7E16F140002
X-Rspam-User:
X-Stat-Signature: 1szpe87ctqznc73gnshnk6s7yxd6jc4x
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796971062-555964
X-HE-Meta: U2FsdGVkX1/zARhYQcr549p9teu3+xwFBkrqouUY1PwSlIt/Lxgwyb7dMynh1rcd748WI67pEGT0GT1BGEWZomhC3cIK7M0EzKxLVmLQXkSmV8MKTNEH18i/a9M1psu2Mkga1p/wo18a5EgHu5ynBNJmmo+eMDr+7fsze4dzhlNP90UzsU3AT+DDUgVlJJEldcbwkhhNLxb/A2ICFmLHmynmClV4SBVwhLiMn8eyXGa97us+ok4FkOk6clEC2geHes6q6ZfQZrP5ofdZumxN0kqQJTsWaYriMKDw5QEPDWNyCRs1bhSJ2TnLn69XqwnW5Pqu43sPPElBE7Ehwd8Tct1fxslxKlx7/Z6INnkl8CwNeDitTOG4nozpBsC2B6gPN/2kStzLUmy3pE3T2OOVc6CPqYuqaMiWuASpycphDbzFz5EV+jhCrFL0dQhcN2fSPrVfL+BFb7ZkSdCe2qMjxoAd3emjYIFnLEhPOMUpvmh71jOvwl1nLfkIgaayD7wZ+rVu/SiLdGcjXzaO82rRXfPJWuVjAMUxJsreccuAyy6eCT9R09ltQSBDnqbEpuOqsJ3hqsnJCL9p6lUdYw6xLtSVJ+FoIuby4O16RKAdGEuVYXdBv07K3ni2m3UfpL7naWD4NJ8VnUuKVHBLXJSdBReu+80aauxmRBpnjOy8lIcAO7GA7Uk3Z7yiFhbX7dnhQn4Sh3w8zoBhALWFEGFpj7gzvXUtamHL23wUl+6W3WmCoaM1iPt4yJONPS1yCsdRXmL9hpLUkmsxGdR08vAChYCBKJr3pix4Ge/Yyi+1ZrCAZ/aaRiN6y9hv4zhG9T+GyFn77nPJcoIHNFi+O+PK7J6J/AbtAeH+zhAhQCFM5Vnjek8OffNfwjx3V1BQhoKxKfp6xNSYPPFDuF5c72QSkwQvAya8+H0FN+TwNRVYtYIonc4EJdEGpaiaWp7wOZm3iIFM848/kzWhYUKdd9h
 oSes58bv
 bMP9Tdv0mwtdVIfwvzcXXFnR4YgEe2CzKN826yQOt2r5kptfRel/BUl3KUkw7eJazEfWF6c5mmvMKPRicGH3SyDyxlqhUxxopClrk5mjsatK8nwGkfkxU3zoqCaZBlmbGPC5MAkQOgmKvaEoU547g4TQHxa4rl+IR3NMjnq8gu9ywnStvq/Ow4y4ciP6yuRHHg4w7cPTKknWWeRBz6ksqWPpf4g0YH8YmZv8iuW5IWJwnMIhdYkZmlvGN0tcRsErZ2akg1apEmZeajegspNbcHKl34VgLXu1RtaEyrZe4+KMH4lQex49SCT6i/UtKN+HomyEOJKTM9impeuJebpH+wVOAgbNqNTLsptjwxlKBNzubWeRyr/9F6U0m0eVeBAC/CfgnvCX2b3dlo3u6iSw3BsY/X302UehoVHZaQLxfgA0yO7S5wM2adEUlZ3c6FP5VMlSQClvvSKtRSIVOTJGtMJNfYXfkHcJE9/0O1maDSdojvSd12U096A4Ijsg4bErl4Wh20TaUc6gcWisSeopFIjHcagXyMwNugRWDxnRKLSDXGEx7gssA7UCNoAq0RREX9nI0syc3Qr+a1NdT1ECsGoB673kzYOMykAILUVAnrs3jRGw2RHoY0pqEZY5h2fB9az+J2LJwzw7w1thWISbjvJUKeJ970BY1KqIPPyAQpe76vQVPUT0byADuHg89YyjeH5HYb5sYTykjdH44XJd6lmidBXWPhNHRUeNM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, this makes the cost of enabling KHO much clearer.

Reviewed-by: Chris Down <chris@chrisdown.name>

