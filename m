Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 722E7606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMNmVj7N
Received: by kanga.kvack.org (Postfix)
	id 702B26B05B2; Wed,  2 Dec 2026 21:24:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D9DD6B05B5; Wed,  2 Dec 2026 21:24:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F07B6B05B6; Wed,  2 Dec 2026 21:24:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 305036B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:24:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B771B160544
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:24:53 +0000 (UTC)
X-FDA: 85501078866.04.A950E83
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	by imf29.hostedemail.com (Postfix) with ESMTP id BA224120008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:24:51 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gMNmVj7N;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796264691;
	b=7BMZURIYbltgLFjb81LBnRtLRNhiAZx9E0gp9Z8V6g8YhLtoPM+kXD3wQD0U9LCI4o9TJL
	ffOUhmhYvfZmqkrLdbSO6idWEv/oDpG1pRe+Jejwbv/yIgaYhERyW39BDRxGQ6ROOJFChE
	WUDvBdTQxBuqey4hWt7KhnSskkzFIh4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796264691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
	b=aYGBHbzFpauesxu0hB3KArZiRY0LtzaSU3XoCyuOpejw07q770BDV8w9uvuDAptiCcnw4L
	j1E4lhgO9X6b/rFfncFJIBC0lKBnaWuxj+8iHzZEJGv1HBeK2FHL8sgMpbFXykLvweLnBZ
	ZMX9hEGy+KPxaxPgD3EgEAmmMFS7Xk4=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gMNmVj7N;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a50e0f92so2200311a34.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264691; cv=none;
        d=google.com; s=arc-20260327;
        b=Q5lR7Dnb3Dg5mhOLZNDJ7TnbRuvAqbCvBIR139s1AbB8qhl/j5LsHviAeqhkpixG7F
         RIllWZGL8hfmj6dDXX6RuJ86LU4oHhEVzaKfUzqaI2bEJ36dhOkD7Gt9KRrs3qpmPkru
         uxoXvIdLMEBcTKVHWZSBBvP7wEvE+vapnUuzzF7olTX2f6yJeGvSNWacYnepMLxE9z1X
         cJXS2nG4leT+MsE+KS43jW6rIt8xg3okVACljzc7UcWEiXGax5eG9QetLhS3mN3iX8la
         ugB9Zi5iHKUISoUR507mno/pvnMj+IsOZwdlbaRye3ahPUckdXY2V9JUn/3MtUIb14bP
         VmjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
        fh=W+C3t0C9RYSptHUxn3/s4UN/cAZ3MHIXqoYi9Ofp4gs=;
        b=l8E4l2PHGwUNYPVg7e7659X4WnFOKAi3KezndboETp2/03rI8awivtlpixsYdapCAT
         oTabS4/9Vv/rqt1ljTecZLTJOO5Rr18DGZ8fdj8RV16pMIN9vX6GaArv+ezN99ZTWFSP
         jzgisX1CzECUwBNzuwKPjUf8+ViW/6tNzhMdnb4oRLgK+Waku+oAwjrp3YIM9KwO7T0P
         WS+RWnKNoSD/TOAKqbOl//cuYjENgQg7IrxtKIRk+fbj1sVOuF7zerCcbAU4WW0UE8MZ
         v8zNYHX+vgmvgk3mj6+RzMygm9CNC8Y6GFtBe5IW20MLNU1wGJjL4umlbcOnkz/CipXC
         uuCg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796264691; x=1796869491; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
        b=gMNmVj7N5/0kEznSaHiTnGfM6XYKOxPyTJKo+PxO5OUuzJsXTB5k5jUyjqpgCXVUY7
         FsBYNsLzRkbxSF4NuoW+6PqpLXFoLI4xQulHqaWn/sQfbyhnu3gRThbyLbEazUTeOS9P
         i7ltHsuAfwE5KmtMl7/3s2Mi9v41JXBbSUgf1bXicaEmj/waJRBW9jU7/YdJnNtE4nQY
         aRV0PdtB0HfXyRbMeAhEBz1nzCt9jblnuqg7R+VFhMjWLslJYxe/3x17wrscXamxoGzG
         Tw7nY7wwR01Gcff0uQco7UCUq1b3j1zl1tbdsLYsjm28dfznVUDSjPAhgp5aKhjDsxZM
         9B3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264691; x=1796869491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6613l29/9gmkyQPI+Ime3U9r1Tvd/sKm6IFECehaGw=;
        b=a5vpnK48mO0BLl58PFGXFeFKFCHV6N4qZin2S6oiP4zxrVObpSQqjXxSuXE/3Q5Gnp
         Qi5BtywoleEK4pA3TEhr5D3ppsmLe2d73yXY1Bf9U3iT6ut3WFNb1J16mgdpKpUzq7uA
         ZJBu1345/0VLJNEE2FD+APC+H66vwC3ZT/vtki0foY5TtO1nsmZqnNelegi/esQqueej
         Rr6Y8w7Q9QUjhWS8Zxo1DeQ2CfwmGrK3zacBY9TtRIosK8o1XKcYiJT18HegI6oKolun
         k2QIddQs3JJjbJuAYXimEbiyFgqDVzzol2R9BR5W5/vA+Zn15dSoYq8cahi4GRrFYDW9
         y4lg==
X-Forwarded-Encrypted: i=1; AL+hErGD/f+387CAPxlxaRAPKpUWXymt081621/67TdXwfXHyW3SoH64dH5N9s/emOs1uiQtOQSqptTypg==@kvack.org
X-Gm-Message-State: APuU4Z++XnvXtGFXea4uH47NY8040VHzcT6izTxcgENTIKrOMrjqpgyo
	VjwupGJuCnlYFJimeXnbkz6tk7zLLtbFBALwgaxvLOxm4hw0FWtbPGZMgS/IPCwwWlcVtb8YhGd
	4S9aEN7gDHR68CKlXqCxjdcG1k9NahrI=
X-Gm-Gg: AZFdTZe/zOT51m8oNQIFZr3LON+naxeGWPew3j2HJ33o1fioDyzZlx8PrU44out/3lf
	CpQqmrglDiV9SN29wnzXKf5UeArufIYoiBGteImoU3wK3dGHQk7SZZp3WLemhcrhbf8ciHVjyX6
	VmcJ/K2NApQuu3iLdom3lhe8AhDF68mnUApUlXgxkFLxckb4uq4NJz0dYSPFyLm+sBAMXTEyTAJ
	hHGY+RKpHvnhtj7Wg4AUQkoQJTR4d6/c97S0NCc8rSPybAcumhvrTwi3b4IN36GqS1q92M6Azh4
	OjG8lrpu1GVjd7/CJNp6feh/4rPfT6Koa7LeW64DwQXedrUsFErLcFGbWOvipot/QI1WYm3WUP7
	KG/Zr7xjnHrSwZ9TloDHOZCpayNskUC5kTNiZXQIwnLdIfgm4fr+dr3ARBzy/dOrwwObI6fkERE
	SjZVVc5r9X1x1GkNsTExdoJUoV1ms=
X-Received: by 2002:a05:6820:1344:b0:71a:e091:7368 with SMTP id
 006d021491bc7-71b3920f35fmr34611192eaf.3.1796264690504; Wed, 02 Dec 2026
 18:24:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179623279152.18.12629425945716322074.b4-reply@b4> <20261203013945.1143848-1-sj@kernel.org>
In-Reply-To: <20261203013945.1143848-1-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 3 Dec 2026 13:24:39 +1100
X-Gm-Features: Aa3M54qXOIQJ2MWG5ONAnQvPRuoTPqPZD5F4MFmPdRnq4Wa-P4BD-pq3R87I8e4
Message-ID: <CANOyQmF_OGe=geeevstXV+YMauJ2ieZbkhjcW1JCT=F-B8LYgg@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted
 sum in damon_hot_score()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: BA224120008
X-Rspamd-Server: rspam12
X-Stat-Signature: e6xxbi3agq38oaugi3hrsgin5p3ugo56
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796264691-733355
X-HE-Meta: U2FsdGVkX18iEeYdmq7aQJ8Jv28f9dh2i2Okw4gDO7HKO40jZWO26p/cyJXA6YThZREmy2GajqN3UU3rMkRAXnLexi/LeGWN7da6OClRrz1IscnIpjb858PSxhVx8gWRjKyFKLp1rCs1cU2+10eA+7G8iJLhGXxHQ9L6FIPlMjddzdSu+NlM8Dx+e50eGsqpGsd63n52Yqrq4QBvzxCxtH27ELARsQx23oP4rcmT78oa5AeUQ+T/C5m6fHJPxarXFkS5GaYaa8B3U8BEdlIORVebcYX4phn5Idqqn1ixiTpxWO/1y3huL3ULiQ+VTrsSlEemeCWZjGG/g/iDXyloP3gINuT1HnvK79tz/+MH6p5Xz4wXskI27JEyZHjCbpZibI8al+fiAZ42EQVhc0O9HSB1bxQ3F9BhnX8Y1xwme0T1Tq8uGtcAu+kT9KEVPXqmGqRmYQc7QwovV9waefBPcmOzgLtDdu6WD3qIORfr5lRfipU8DVaZZFnVaKWeREEVJWg+e4aGiEP6euT62SwHY9Obx4HoBb2lDKy5OU41AFx1NU8OwPlnfSOkOu293EeELk2MOBjBrj+h4+TNaE1Gv9W6gRsNDBWL9+N50UEsbg8pvkiH1KbDCTYa1F8w3wFWGzzqPZVCjpb5uYT2kD8lF5yy6Tl3oaJ4ENrb7Iskjb2L207kmd08v0m0xXIo2rASP4DsVf5e5re/WmIxnHnBo0I3K1AA6N132C9GfeGMUgy7CVSPsE3AqYUpSKsUeynua2aKi3neYNcnvzLZ38/kcly34SkyHBfOWpkrrhk3YWTEAm/8XkLc5rqd0aak4xxXDmoNMZ2nviNHeelu8d6MeU+yX9Y4BXZ21Z9SsDfNDVQuMxrVzp1lqVGkt5pSo9G57iCA0unFU18KpdJhOjeJb85fSDLpuOKSFUf7u6GKhEmm64jZRB8b1lCg7FZRDOCMS8qOb5PT4shoiJdNsUs
 GaOyr3Nt
 8y1x90s9UEBGe7wP3dNuBFT4eUmwMYTNAOVTYE8R4zCkzfv9qS8+JmLPKA0ZhA1m2RaOqIa6toGGBybquwuoO/4WgUe47AmlN9jVMW0VX8ThxA+47jp8iYONVTGXYNfrnBbn/HLtoawg3RLx2r+Q1+wkrbdlKuyRYF+TrT8jDxuhiJvVIeUkRNEHIJq3+qv5nWjqsxxksVFkr5682CICqzv4/j5WMB9FHBqRlajx3HlcXE0GmaLIzMhLoXaYJgfMHOS8FsW3nNseJpJP6RbKZVhOzzz1ixlHRHXEUKFx1/kV6y50VOwrLkKqzH8EN2iefEW9TDyKSw1HQD8cr9iwzWgFpDKfAR8dPAI6CtjX6CYhwDrMCjTm8iaS6gUsRunnV1XdB2yRzYlcBwqEhBh5y139CkQGmr8ZhBlQCa2+GAdZxF4C+u1/dDYI+7ZvyO5Ek/T0GuM/+3UqmCveGTgBeRWp1DtYvZoI8TsIIorzo3NYVT/ssC03KzQa9HE30OG/1jPqhHc5zzKCYF9rPvd4OwCvf7W8Gy8I62XF4M96CvQkyqgYma6zFczY8zDc6SP1AdlSixgASsCW6M5FtJ7gQzukebTU1of6tG3QjyODkGnFX/PzQsQ/HQFLR2vHtPSedPVWiFB8sh9C3CNz4EzjNJVdznhkehxBzFajKY8tZzGSosaracYpUT8KHSw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Thu, Dec 3, 2026 at 12:39=E2=80=AFPM SJ Park <sj@kernel.org> wrote:

> You're right.  But it is hard to imagine if this will be a common and rea=
l
> problem.  Do you have specific use case that this can be a real problem?

Yeah, I don't think this will come up in normal use either. So it's up to y=
ou
whether to change it.

Thanks,
Aveline

