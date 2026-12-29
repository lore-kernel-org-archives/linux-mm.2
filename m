Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9564F606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 14:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FaQTR13v
Received: by kanga.kvack.org (Postfix)
	id DE92C6B00EF; Tue, 29 Dec 2026 09:48:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC1706B05B0; Tue, 29 Dec 2026 09:48:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAF1C6B05B2; Tue, 29 Dec 2026 09:48:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 963726B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:48:06 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CE03D40155
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:48:05 +0000 (UTC)
X-FDA: 85597300530.02.E1E9FA2
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	by imf30.hostedemail.com (Postfix) with ESMTP id AC3318000E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:48:03 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=certik.com header.s=google header.b=FaQTR13v;
	dmarc=pass (policy=reject) header.from=certik.com;
	spf=pass (imf30.hostedemail.com: domain of dickson.wu@certik.com designates 209.85.217.51 as permitted sender) smtp.mailfrom=dickson.wu@certik.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798555683;
	b=5E0m7kwBHzgNtmPDsYkSuL8xUJIUnplVM6DnxL8Jz0fYEXocUkN4JKZxCkVUBENfFL9r+O
	fyQVcQuAlg3g2PEHP145hwIX3v9iI/TxAs1H0+U4e/Tj003Mz5Fwi3gWdncJgqVsnl8vXX
	vIh4oWoAXb9UpgqtsfegKwYgW8iYyL0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798555683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
	b=0KATuwqj5vQWm3fHwGWcX2LKoKEi0rYJRF4DCU425jtWvwiL1eHaVmXF5OVtoY6JffI74N
	1NeRJdijZ9i+mWv0WtohDqSbBWoiEv2QzIaddf0wNRSA1HG3F2wix39n5kU/7J2GQ5emJW
	IO+YAgckXDYrnFcUo5MhvYN8tG8XeWM=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=certik.com header.s=google header.b=FaQTR13v;
	dmarc=pass (policy=reject) header.from=certik.com;
	spf=pass (imf30.hostedemail.com: domain of dickson.wu@certik.com designates 209.85.217.51 as permitted sender) smtp.mailfrom=dickson.wu@certik.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7dd88740877so3387972137.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798555683; cv=none;
        d=google.com; s=arc-20260327;
        b=N21RyDrdzQk0sf4qQ0BD5czzq39Q0mm/CAwJ1vNP5W9Q0Z4AfFGyECUcGuKGpgFqHt
         vFnRo4l1IThIwmSFdTvN0WA64UFPjLr4QAvngsaXXTbUGo+rAN7bZsITOEGkdYYQ1sHk
         zklT1d51xNW3YzLcdGyFfI/yh3ChxGfuSrgn120jIzliVUB2sh0tOBgW9Q6sNLuGaQxP
         zAZJQHFOwBRVG6TJhzUdl9Wnnxa/SH6qye5yimO8sCOZQFdmsM5YTrrl6PoNcNmZcD2f
         FguoG6IOlsKZ12KvOI4XcJpxu8m9KTT/PLSmEOR6hVE1QSv6ChieL0JLb8h3Otfglofv
         wlSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
        fh=1nGQLb4M3MKQjxLGIPy9iN9DnUkfH/4rjereQySO0sQ=;
        b=cWFJ26QDQ+8mBlR6Fag6zyIFOfCvXYQ5xA937MR0I1V+b83CFYOP0d66uIHV4Hrdlv
         LYRk1Qh5cm5eKJQjsIRCOJl/RuSU3uUG+hFXA1VuIZ0RUgSTwiAA9eNjP1pPmEcvzCxQ
         b2YU19xdlsNEWq3Ad+gesdJPepywAfggRUvO14SmL1Vi9jHa91/GZqP5hwm7aFOdMtsF
         TXxJ6kV1w/Y3dd8pPHpvwnuH/5qqsKoT4Pe0oj6Ng9kc6lDcW9yH+IjLw+IIVMOHoZ3K
         WWJyIrbYL3L6WKqaZ4MFLbk+vvVQGwX4T5orBusZsROpKUMREi3Qzzp+J+eqSNipLEgw
         2OCQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798555683; x=1799160483; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
        b=FaQTR13v+j4eJTMDCeYtMLGKOrKkCqiCBjNI0pTDxN69QrYwT4d1/4oaONx2Hwo8T9
         F0SXIPu9bB8ip6Wvb1rLH3559m0JdbDlV/IkfgZOY3nfKxbzNVzWfPGpDEbLoxYf8JhL
         EJIx33v7DpkLWSKpXWOydFkfHrAE40I2if/uQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555683; x=1799160483;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
        b=jWIstk5ZTG7Ou3KWH9QBdr1eOXjug3rp2jKAvGnKHI1U7ILABO6lFd6l8y6fuuEPGe
         m/UITAU9nvTdiFL1ienV8XMRcxHDT2Ft0X4W7Lqf567PKDJ/nxXPt1by1Ge0oXZcXyVA
         grNWHRbASvJsoKP44IkO5Q23hrfuBMYMcKCCXVRXstvETnvEEW0R8VaMVOlyH7kv9/Qo
         8DHSnWkC8goB8e/OBgWrUAP/PFn8FL6jCZof/evR0pCIJcLHfHxeuvIUys87YPDtQs2E
         q4Gh80kLnj7cqJ0WA9+qrp7WqR6/4RRKoIQAissthZwmQZgGzZtRMmoYuSBMcGYxaRWb
         x0aA==
X-Forwarded-Encrypted: i=1; AL+hErFOb9atzUHiakazzmCTQ3bPTpxIvej5+2+zf8tGzifl7zaWz+ruRIPcJUvTcRhZ6j2kGgG/7usS4A==@kvack.org
X-Gm-Message-State: AB4q+uGxOmE5trLXrhbJ8+hatOwwVOw59h+DoQ6UhFl//fwozBSlxl9i
	rMSf6W8tgN81OMfPmkStRMbRRLhGUtuPGnEIffll0/M7VtiqMmRMlMOvnrQpDaxmPydnIZEWBGO
	mrbSq884+Fu1nLBMXyoiM6v3+oQDlBaQcl2sYIeV0BQ==
X-Gm-Gg: AZFdTZceAumN0Dg9PfGvwHKoFQEENGP+AeZCNlKQFvHAWIDpfmXMmVhNNLPT4qoxST3
	O4Rdnoki0yJtzS4SboZRwCfb/Yip96GG4YXXEmeLd8LWq5tArQahjIrOHy40kXl2o26hkv9hfG5
	jySAramhwHIobLnH5E5zuwftk2wnZG+ORRE5ZCMN9R+NeXg0I0oQHXkq1qBUHJeArttiiDNx5uV
	XaYbAMtnSuIqNYHjKoiFcKjXFpP4am300AqqthEVigXzYbxRQ2yvJwbMvHZeRmwytpwrsQxL+Wi
	FwbPFw9gNuelCYslhn9oWCJZ8OBGaGC2bFuCv37BJr/cgCkKtRzQcbDb8ihKmKyRAPr5i0AkDPX
	ED/YetqQKg+A9YCghzKcp4zBeDYGpxS8KXR5xB0PeVMGSDB2mphoR2fk/QzcbtnmY1cWXDMnqQu
	kskLdgQ+yQQ86TUVzZXQbWWMLoh1REjPPSDB1vfuyPEBIrXVxEmasqFFGENcu+yMEjpv0/9ZQ1g
	KTeVfzs5q/5eLb+WioZbxHw0uLIC3Z85zHyQbEYKMrtT4Ty8PUmep7UwzI=
X-Received: by 2002:a05:6102:2914:b0:7dd:b2b7:39e with SMTP id
 ada2fe7eead31-7ddc0057937mr6964280137.14.1798555682704; Tue, 29 Dec 2026
 06:48:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 09:48:02 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 09:47:50 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 09:47:22 -0500
In-Reply-To: <azOmJxDvmbyOFVke@kernel.org>
References: <2026110450-golf-tricolor-c37d@gregkh> <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
 <azOmJxDvmbyOFVke@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 29 Dec 2026 09:48:02 -0500
X-Gm-Features: Aa3M54pelavpjcfW8uJY7-tis1leDsuQpRcxp5Im7BV3i6mxQ5zA39SsVgRJIOw
Message-ID: <CAFaZ9eozobZMQe0S-X5zwdX7_5w1a8wBApy8KpD-P4SrSCHunQ@mail.gmail.com>
Subject: Re: [PATCH 6.6.y] mm/slab: sample slab_state once in kmem_cache_destroy()
To: Harry Yoo <harry@kernel.org>
Cc: stable@vger.kernel.org, Imre Kaloz <kaloz@kernel.org>, azpijr@gmail.com, 
	Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: mnbayh9es14dpp14uo5y8ja5m4991ikt
X-Rspamd-Queue-Id: AC3318000E
X-HE-Tag: 1798555683-221734
X-HE-Meta: U2FsdGVkX180JULw6rOJVzHmeLqbtwNzra5nUjrUCTugg0Nd8axSlyjNEyhN2YdOve7gf01kk+NV/dhJWnFWptezjAHw9yQGH9lBSUSd9GHtxZnz2jGGnpI6JS7q+1alAS30WaPGrgnQjMCoDgYSfl2LBVJT3UAD7mVyIg2gSro1iaY5qKQWT1CQ9xwwxW/JXgTgRk2Z5j5wp4w27CsmXU9BSFY/v5QRz9sWRLojRY9aQ6V020JqoO9+bhG59yJWNhv5NR/vQZPQ913rCAmhdHY6xO0F3VW90hIhi+h/WqtzzThw8iKyhUn7TvyvjaQBDsIi2qDrQY/2s3O6e2rQfh/7pWGNwBH1kEuG+F1fMupU4JEvgmGD5gR14bimFDxInAR+mBdDQowZ5rz1ryZIVJe/Y+l8Y5C7ggujLWSauRJ4HPYyumh0KjbW06+ZuTx6lqop2NzTYq5SDzpUziKtEbPmsXhZjWgsSbpbfdJo4BZD6mFDhAX2AJdhpb/84zwqNGGji6HjJ+4weafX5cpqGMRznq0XtnS9vLYSTEnoLIDZYclCT2Q2UJXxGFBBBEORDePSe2Th85erZ0Y47v5K007lqV8OANwma/CbKve7a6EnyC8yqg4lUiEOcrlkM/2brxcUuIItEZnvyk/yLhv5YV40jiJJuAwavaGvSwu5b/CfDCTDUnVIf/gGVuGlQvd0KFR379gARyGJhmW0PzJiG9NZCzMa86HaBtQ+8ub96HjPtomKpo9U8LDK6dk4369QEiFtwfcyJn+ZQ/ouvVmbn45myQbaY/H9WHXp/kQcPWVTXxCIfwZHv+G8jEoFdZCvcf5D4cPAfyopqf2so/lKxT+yjZw+9kLLlQY5oN+WMQJ15wU6OjgIxC0d1/Q3Oidsbf+6KO3FtYontZWCxk18zieNlLk2oT825BDmJbF+OhQivTrGUKEWNE+uy+ICMjoZswjVghu46EjCR+exeUB
 sIL0B7LR
 54gUYw79x/kMYK0gJMRUX1JqNfZpEsArZpC4PkgoqHZI893Bl9sWbHJsu4gGmUsQkUy1izjESefcrSu6M5JTI2nZKisvxXEwNJdXfAILEsuJRK5m61PaKSy9c8C6PLn9B+z1eeqBZUC6admVKAsAdZWs2UbVR7O8VN7OK9wLik+gg8ac6nd/u6QMyCYo+CzXYwSLdTclXzbTSdWurVNhcWwTZh8f5Egd+mzMJGkNFrDtQ19OGj/jmA65Gvy2nr9cyIfbWhP2UqcYguy1IAf28Vq7rdcrk5DY1jFxM588RhLmEd6n88lu8kz4+AUjK27rK7WWUYgXpV/aHmfrGlEG0pzCUsCyQrIfpp4I5uDeQcwA8oFipg90WmNn6186gMvdbk43r12hWbgDLB7AS3hvSm6RJjbknHZXDP7pmtsYlHX9ZT9RehMY2D0LZp3KfF+ReOM179xbXcrhp/8HbntcrYizvj4tKEtHFvT5/d1xOee7e2XCiYOXsTwCiqdM/FAPRIFigyRP13bfDC8Fr8q4isjT5PGqTTOd9bPHrD5WD3gvADrbO+6s+jEZuu8i9Y8vRTv78pMU2+BeN6a/AKbbv55DtWF5cawN8LiM6YULVzNtg5lUc2MDXaqoJxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026, Harry Yoo wrote:
> What motivated you to backport this to v6.6, did you encounter
> a real issue (without prompting an LLM to reproduce) this backport
> will resolve?

No, I haven't hit it on a real system, and I didn't reproduce the race.
I sent it because of the "FAILED: patch ... failed to apply to
6.6-stable tree" mail for this commit [1]. The only real sighting I
know of is the sparc64 one in Imre's changelog.

> The race has been there for decades and I don't think it's worth
> backporting this proactively unless we could observe this in the real
> world.

Fair enough. It does have a CVE (CVE-2026-142796), so 6.6.y will still
show as affected, but I'm fine leaving it out. Please drop my patch.

Thanks,
Dickson

[1] https://lore.kernel.org/stable/2026110450-golf-tricolor-c37d@gregkh/

