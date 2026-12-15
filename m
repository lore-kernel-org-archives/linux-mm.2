Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6447E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3VxA4ir
Received: by kanga.kvack.org (Postfix)
	id 541566B05B1; Tue, 15 Dec 2026 15:24:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EAF46B05BA; Tue, 15 Dec 2026 15:24:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B2176B05BB; Tue, 15 Dec 2026 15:24:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 044C36B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:24:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6A28CC065B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:24:16 +0000 (UTC)
X-FDA: 85547344512.22.BD88E79
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	by imf28.hostedemail.com (Postfix) with ESMTP id 703D9C000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:24:14 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J3VxA4ir;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797366254;
	b=yTAcTNXKqvCMLYTaRHvdjDxjUTcGcO/rFwdsIV5SNXppXpkcSyMOqbuTqoIzVrfaDZ+rB+
	hSpW7teMkjfpJXrlJFzNje9Shdbzg2r9CsE0sb2liycf4nq/gtGOnqLoyNz+7prssV2geW
	bOJYWAnb/udGeDI5CmUw/qj5VTdVnYg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797366254;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
	b=gKYIXZY9dOV31iKqo71+EvQzOF/jg3itvcEoCjtfeiapl1Muy4Xp1vmm3M0BhvZyO1EvYC
	KMmqSlfMXWEPqJfHkIWgyTcOBq7KirsLbjSAVrXpWWU5JHwX/cswr+t6VXbq7eHAZJhji4
	tS8bYd4Uk3X85ncvfZnkDFSDsD5mccQ=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J3VxA4ir;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so13183151fa.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:24:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366252; cv=none;
        d=google.com; s=arc-20260327;
        b=D5CRK7IBrmBI3N9BqCV4dmo8MBJputG01jjDq9QOqJFgygw1tHZY5r2B8Xc43hTLx4
         kWdcYj1rcM9Y9MBFGy2DN8BamrcVLgWIMkACnfzPoMJ9cvkGNmyK/q4rSqNYGMtXLBpQ
         huLeTr5R0c6bCRRoLjP4f2wDczChUOM0ubx8gxmeVcujyKArEqe6O/ocH797DyHUmtdO
         8tQ5EQheey4kmjg3JUIf3hRtQFruZTualGe6IG/DyK9aQCGeACJMqOuTmA5heCbeWbmt
         Y8iseRrTL6MujC1PIhwDPI1H2R/ygTDbY4oXWaSRY34y1LbV3mgfijDByV6QuKxtHu8z
         Fb0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        fh=eDk30HRJl+1fRZU2DxY0sQDkUcZgCciWJs9rMX8UVBc=;
        b=pH8uyLSTm4x67Mc1Rx+YtLDNahsIFefq+FVG8Yh+IklHWMLP/2RhPcGkALlo1u9+h2
         62d9YdU/uWj0CyAEtsk/KBn6AJMF0VT+4s3/PbPbIauCyVQ1+FfkVA1LQMU2Gp31MnkT
         6Qg8nRBzaL2pzAD+sRc4lYNPcD6rT62SxENErEerQxTUDSv55Bv2fwH0H07tdw8IGolH
         G+6qSQ2hRLcelln0+wDjnW+vmXntLv4MDtYYETOaZVuee73XaLMZUBXA3JZdSNgyH+I+
         j5m1WNMRQQXmE42p8W51dbdB1JmRcETS2a7uYAuW2z7jxio3lDeS34S05rVEfjLgQuzS
         E7FQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366252; x=1797971052; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        b=J3VxA4irXYUD3yQNr3tc2eCFw7uQhoc9RNLvLoKLGaKSdCUJsPqTCvCBAfGY30oRre
         aGHjoH2FggXS+5rzxnXlbhGIUxHreISONrZvvdTQ33hEBd0ya0HX/+hxs1HBIGx2qFhA
         DPxyEVzhH70+cPC3eaCVfNHfZvpD0khxUZ36zlZKfcgtTRpHVVA1cyxd9TfzMGGy9+f8
         K1uec+35Dp1ilFK5I2gkhujaTGVKi55fEYanSotuPYdxQ8LGd1b/PXfEhCNH49rcAYjG
         gzBtme53M5j+ppraJeaj0RK19QV/x5SVkMibRDNVlu0CYVcqtklvDVRCYOTgcc7sq4h5
         F+2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366252; x=1797971052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        b=S9x14hjVJ/9kdUr5Zf+O+b13mQBbMmajOyvjb7Kjw0SelhEKUHYVeSRfLUsm9qQDmw
         4Pi+PCtoWTkISo8iHOq6+k8RzIH0mhEogtQPtIXeny0wIgdoLxeq3+YEtKoJAQXnSCZ8
         ILkKNW6DmjZ59assy16lU8FaTBAF3klctdkbPX29U2DKKQQwahv1yM9uSSfGNY1z8AUw
         wtDijHrKArU1e6N4H6s2GBsKomipdsxd8NPdnOpek6mzNOZjmc2Na99BCwzJz0oFeF8w
         bfh/7iJ9sdUeSVbQjh9FpfszE8qL0zFrnQuQND3fCH63tJw4XWJOPqCyEdEGQ4/XLMVi
         ME8Q==
X-Forwarded-Encrypted: i=1; AL+hErHZPqv//QXkO/qpf6pF21z3P7V+qYV+RzGTjduOqu+VvKoIxg4DdfWTgwyZOwp5+VPzETcZo09LLg==@kvack.org
X-Gm-Message-State: AB4q+uHMq3WJvBcROFRpwNLT9F4bKkcpMn6JHxmWaDp6Fy2QOx6LL9sh
	GlR5gsJeVyZ588Esf8pDySdECpsoW6fhrxhQYou7GMeZ+dzvqGGTMCgk3bbQQKOHcNj7LAWXXEo
	4pKla6amKP1FA0pvFRBkkz5fzxNDi4wY=
X-Gm-Gg: AZFdTZdyUO2FXTustbMzMsl/SDhD0RbMIaPKPvi+KrvB4v26kLmzks8IiN9g91Rr4sA
	7gdOmmWmapKB0wMhus2QYUSUN+97iY397xkn8mjORAzNCqR2PwoAsAP3hx7kBzsZt1ELFHpvBoB
	Hlw8RRrPw+PPdXncTVwO/roHnzRcBg3iUSsFU4n/OLWUSocoZHZEzbYTsqqUWK7kqlM5AwOIwOX
	1te77Ci7kK3xbCJ4boaX+HKPV6sbGDVxVtRHLA7zRF9idqepOla7JE77DZZUFp7jLVD6jPhOD41
	UFPe57D8cVzEoRZi9Lm0RNg2sPZV8+oZMv0ZQgDnAmDQ8h3nlEl8rt2uoffuIFPYnuAZdlqioRC
	bpZgO/V8Tfr+bCkt2dGEahvly4tFZJp7DiThQ
X-Received: by 2002:a05:6512:1042:b0:5bf:dc95:3817 with SMTP id
 2adb3069b0e04-5c54c01beb6mr70819e87.15.1797366252109; Tue, 15 Dec 2026
 12:24:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com> <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
In-Reply-To: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 15 Dec 2026 12:23:59 -0800
X-Gm-Features: Aa3M54ooP-HferUYMg8Hsin9oten7UoLgRXQpgZZmU4UoMkw2wACmghifeGc6NU
Message-ID: <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 6u11rs5w5teg7ujkkcy3abecibtphh5n
X-Rspamd-Queue-Id: 703D9C000B
X-HE-Tag: 1797366254-93405
X-HE-Meta: U2FsdGVkX19+6BJdUBZBJkiNdQ2f84wP/G57B17eua31TEiPOeGYRWJhfauPdpVrHndORkwfoNvb3c21/RLb0NRyB3NSnLxnJSddhJKK3VmVOO8YRvCD/d5eH+wMVySWbIysyCw92SYrT73EDd3JtzNTUYqwLb7rGtO761QEbttyYXhFm6ylhFKM6tEWDoZnbK8laSy6OxHv2oeUDdvX08xFZ4Mj0i7nbwRagZawu87YmS/1Xl7rCUHb2rf0GdTJm4SEhnotLvvQIHqWOY70Piz8rA08B1o0jq9DycF/M845JOwXAl4b/VR/agb9vQirwYA6pKtxsrIOWggPDzne9RnE+dbhtBOIJYVqyl0h/lRo8/Qi9dDLWiU5NlabwFh9zyAV7Glu3x6ZObDij0JAp5npJTlW0H0fqhgk6kBHdE0/GOPSMCo0Ud7zZCw1GLw9dspRl2+IZu3yv+Br1EX807WqnsWBCoCP7DWi3jERU/DEqgz+QHkO5LCmI+LytH30WL32yH4G43VAnv3wBsQVHEmEfN4rI/sz6hO5GRppYi9xtdehWvs7jTVHxxSC8CXdpZ2sg8OuKkdBM3Yml/mH6gxXlBNdt0wIVjBiI6OEyawiZwwHu3BT/cPE1Wp9cWbPbVdKE0h4b9noXejhk/uX0Byqe/ktBlrh36hde9+bDUH5RyLcc3ujL+wh126aULuDd8c5GaSYeOllnKpqYQhi7S6hWGBRU9dAtPM1l81wJ9tmHCD6eJV6oceHUb/0q5zX93ZoxMzmu4HnSClWc3TmUlxdBvdDr7GTwFHFsB5y41U1WzL606K5zo3Qlravap5qJFiA8TudoT6IBwdQXyQSLs3/ELayS9VTyX14t8okvxsdJT6IB0CVNxU9FSssjVTgoScf2LdTgGD0sZO1d2JZuK+vizc/Wk20A+DT1EeMPLhl1X6AA41I1AOcdSd5ntSNLOP3Zd0330QDFb9uF42
 tR5Vcmdq
 70x1qVznfpl+iqaOzGTXg6Gtd/4GI6QN9NxnET6h7wwQmL0E6DQi3hDuIeJKYM347DQF8nfsF2p7G1LDgPG/Q8Q6CgVP//C1Kxd/55xv1jnprX0Qef1YNd9OkW5+E/5xzfeUI9ihnz9h8mnvbSF//b2SgFVtctwEyeUIwUUCmLwZcMELiDcMSayOVffOPU8jthJC8QG77pZqsahUhCBXI3jAvPrYlYyDS64Gl41TrZ4/VhpTYjzAX5Kdz8xKMDOv0+r1dxrQ6BMVWwVD40J9Zlh0OQkTGJqHhFseAM7kJiqKYRsoiOEmScUpdFjXnuhQlNi2YmPkyGARDuD4TYMqyjpH1Jm0a3p8YQpSS5fHyrzqN+4UJmTmfJ9UskFB24nkTsYbOWobma6LlalyVAszQOkRfFhieugNTX3laSpdgLqASq7bayPn0xSmrZlTkKTQJttLYUUj3RfBduHw50PhtsrgZjOCz7/7oqkvZDkFw3tOfIkLedlkafs0gG9tDBCv30FuoJIHCdQHSkKwAwTLaQ5SaLrJGUDfJpnZRW3KArB8d14YVlTwButAK4QcSjhAWwpxQSMlNBKvMX7h28DW8dFBGsyOvuJunNqJbJ2HOQO0vFnv+raALtyemhF43Nd5qNUrwJuM5a4IJgQMZZoCDstBBqFJDOQ3rOAUcDloeIrOhhFcblY8Wk83S+BO5h+JgC0RRphHv9WOsKpTdwGqPaZ3Ovw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> >
> > v7: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In case it wasn't clear, my NACK still stands, and will remain
> standing until the feedback I have given in previous versions is
> properly addressed. Sending a new version after a NACK without a
> response or any attempt to actually address it is.. a choice.

Hi Yosry,

I have addressed all your comments, and Sashiko's. Please see the
"Changes since v6" section of v7. I have posted incremental data on
patches 3, 4, and 10 to clearly quantify the gains with the Silesia
dataset, where there is no ambiguity wrt zsmalloc page locality
because Silesia is an industry standard compression dataset.

I realize you have objected to zswap_compress() batching that I have
included in the latter half of v7. However, I urge you to take a look
at incremental data on batch compression gains in zswap_store()
latency posted in patch 10 and reconsider.

I hope we can agree that the data should guide your decision on Ack/Nack.

Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
Based on Sashiko's suggestions, some of your other feedback was either
directly addressed, or covered/obviated by the v7 changes.

Benchmarking data:

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
    usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
                Average across 10 iterations
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
                    mm-unstable            p3           p4
p6          p10    Gain
                     12-12-2026
                  v7
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
 Workload metrics:
 -----------------
 Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
3,710.4901   3,698.1512   -1.07%
 CoV Sys time              0.85%        0.85%        0.63%
0.69%        0.67%
 Throughput (KB/s)        63,311       63,329       63,260
63,705       63,815   +0.80%
 CoV Throughput            0.99%        0.88%        0.71%
0.86%        0.80%
 zswap_store()        2,285.2471   2,271.4653   2,265.9400
**   2,262.5814   -0.99%
  aggregate latency
  (sec)
 CoV zswap_store()         0.04%        0.04%        0.03%
**        0.03%
  latency

 zswap_store() bpftrace latency distribution - PMD folios:
 ---------------------------------------------------------
 Average (us)         16,006.664   15,925.824   15,850.314
**   15,772.051   -1.47%
 p50 (us)             16,883.760   16,801.496   16,713.317
**   16,638.863   -1.45%
 p95 (us)             20,323.428   20,269.154   20,199.495
**   20,106.987   -1.06%
 p99 (us)             20,689.746   20,591.615   20,543.885
**   20,442.296   -1.20%
 Calls                   922,601      922,600      922,607
**      922,600

 zswap_store() bpftrace latency distribution - 4K folios:
 --------------------------------------------------------
 Average (us)            29.383        29.155       29.203
**       29.345   -0.13%
 p50 (us)                29.310        29.068       29.114
**       29.283   -0.09%
 p95 (us)                31.924        31.695       31.709
**       31.817   -0.34%
 p99 (us)                33.835        33.533       33.509
**       33.642   -0.57%
 Calls              275,147,524   275,130,861  275,170,246
**  275,162,578
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Thanks,
Kanchana

