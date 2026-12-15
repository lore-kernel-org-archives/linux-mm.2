Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D8E8606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoTWgzby
Received: by kanga.kvack.org (Postfix)
	id 3255D6B05B3; Tue, 15 Dec 2026 15:31:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D6716B05B6; Tue, 15 Dec 2026 15:31:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 212B16B05B7; Tue, 15 Dec 2026 15:31:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A8A496B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:31:08 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4605B1C40EE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:31:08 +0000 (UTC)
X-FDA: 85547361816.08.A76D9EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 5DBDAC0014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:31:06 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BoTWgzby;
	spf=pass (imf22.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797366666;
	b=EqUmFREvxSgODBv7JllYWz9viAXcemlQvIrcWlNAoQ85oEtQ1YgzJcCvobB2sWMkhswRS3
	M7ZHAz50N9C0edsJXCMJLgI2enIv6ea0IMOc0DjEqne+RpBfbv1tY5LrFZ3FpGI78Hf0Fo
	pvqP2lsmbCUDMavM4L25nFVu8D81580=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797366666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mBV67Z6ehc2REtV4FCuNXMhCDzS9CeFHXaGL9ybT4GI=;
	b=4CQeHsuPCesfzuty8P/5U85tziE5l29BO8gVgZhaqNBd3C+zU9Os02q6wj3haerjJyyWFY
	4qg+62zp7iWnUB1AuL79LEtbgNUD0fTVMtMUzFM0+0EMZ5RwA/3vGFdzzSLlcr8wh1GJ27
	Z+g9U4YBF2ancR9MP0fil47O46OtqZE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BoTWgzby;
	spf=pass (imf22.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 87B3E61EDE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:31:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3E41F0156B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366665;
	bh=mBV67Z6ehc2REtV4FCuNXMhCDzS9CeFHXaGL9ybT4GI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BoTWgzbyO3XpjlZ+FYzN0/n/E6SKeJJzJi4VrD+pfLkwfLHdDdf/lUIyKKc3VfwsH
	 ifbNOZqK6rWu9hNJeyEjFqjE3Vm2F1xLlks6Hc5WfQL/LD0a4iWhRrlKIq7XBJtfBc
	 Kc/SPckuQfLzjiE+QXX386E/j8m7+v2w6cb3W0PpqleMn6bkr9DQtPVIsFQI6iI29w
	 bL6SJJ2rVuN03BtnA0Dma2G8KNoEninSsepLLgG4WMWF9zHNQlY2NVVMcdHW2c0Aey
	 1b2ZABZGaxTNei63pGX0ySdu+rZoaUkxo1Bi8sD2RViflTJtdFHzvnKwb9cU70RGoM
	 sAZFSAUM4w2yQ==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c521de65d01so35547066b.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:31:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHc+3PyFG0cfQeV/77OMtbe0IfIxq5KXiTuXOx8hGY0Yj8cqQFrX3o+BWPjPFMWhbRrrHybC1ygxQ==@kvack.org
X-Gm-Message-State: AB4q+uFd6ZNC5pk7kGhWfpyEppB8JGNXa6kNWqbPnxBj0rsLhjYqINdU
	9LoCCsGhlLMzlOdwOs1gvOLih48p44NDHZ87DgPfDmfhjWBSjFJVt+c9JI3oG4KDkJqybN+PWX7
	fTe+Ewy1L8ShLPKhaZOTzn8eep+bOquI=
X-Received: by 2002:a17:907:72d4:b0:c52:1b7a:5e5a with SMTP id
 a640c23a62f3a-c566e264ec3mr74056066b.5.1797366664117; Tue, 15 Dec 2026
 12:31:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com> <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
In-Reply-To: <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 12:30:51 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
X-Gm-Features: Aa3M54qUeVPSGEESNe_wmma6RTZ_zCt36zxa60kr_NgBTfK1k40UPbvPbjijto4
Message-ID: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: a1ueoy887ya9t484ohutgjnuxssbr7w6
X-Rspam-User:
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5DBDAC0014
X-Rspamd-Server: rspam01
X-HE-Tag: 1797366666-930356
X-HE-Meta: U2FsdGVkX19q5I6VxGZEa2uQVhBcnJMhezrYTrBLDHWFvH1/13aE7iNQEEes4ZgkqA/ZJg1cQLJ/DcUmppQp68n2bGOoM6zaHe38yShkm+TBxk6YQVOkMtYopE1UYfNDP/0mRUnxTuwvGnh4xJM4DtXeTBgsebAz0wnYiXuZhFRScVskjNY9b4kqQg3eskqCuJGVe0IigF6o+iOqTZzCeIYqpmNQtcAHupbmTkHMbt9EoU1OWb2CrgK2dNWTUeJmEpz+yWnqQUzWCnd9fBxrDlpUBUq/t9EQUz2pdCNsPxg63Ym55D/Sr2iBryYGa+BZVlxLKaLpo8uVU5nshu3aL1vXg01edBRcf0Ez5oIzn5jUUvdGaDMLWH6AG4Jy0CItp6Lxyd1MTmEodJ0u3wmbcZIN+mxz01CJqxuKSAGRsgyLXUOJXm977+F9FRUlQRdSD1P5v/Zr959AeMG+pqpyuDt1L03MWCqSJLRKMidtjiY17pnk7YS7TCBZd8XmvQwjZIhtmca7l0AOr+9Eov2iVyb0qYs3QZ41Ua1VvQbFxlkJDxuZ/iMi0V+O3oogGi7g2MWSLdbyvNJj8p/N7yKJM2NIMQxxicXEG0AzOpppE1cUJTGj0CPth1ooBLGg+y8LwX1okJsZbtYU6ufAoEY8mtilH0G11A1e55vn4VdiI58V7VJNqujGP6XneUvpfLKAYXDDgWjZ3BjWCMTqvrC/oTx5kMpcUiPELgKUCqh3pKWXLmbJGPIxE0HAcw8VSuoSz7OsMc9qGIwSo416bGKnZ4l+W/6pok5TwYDzmwL2HUlSSBEaH50g/gwpzi3svF8/EMMQFJnqgOFZ7Wtz8c1LPJTWC9o+FDNDl1PNcBwIR7CMF/6pdluJ+1VZivUpyKN2GmsYf8F8A7AkMQAdpOMX9diHG1fFo0yZBB4khTMqVzM2QM1x7bu4KEVHbF+9UMxOwpXYjYLHDqiDxo7qmWb
 K/sT4Zis
 7NMqTT56OZlEm7zmGBaZ3qNnwi0+l7RT+n2rZOs05CkuqRyW2Ht5ZsBt/TGGzeKuS0e1PO+7nyzSs93czEjqNtWpzxgXivA1qpavSDeArFFI1/fA7HwEuI0M1+y3ja1SIXvwGAebqnv1WNcgqhQlwGm+J6FHGBUnCG2JoA/FkEmn1QA1Wk5J4kB6t6U9Ci7qIv8mcwoi+O7qdX0Gil1bBDE6NLWdvsCYue95nhhOBD5K2RABFIqzk8L6OWh5a91MUoII/ar3doVAi+XuZJ09qjkhuSCH75VYTlwg6FSFTy13Eap+gyXX1iB885f++pESZET+ZRgmtXg8v/eeQHRIthfjiQIkVSlRv+M0w/W/5Ym5/ymqpn/RG0BEZYjIgulpiWc0nr2CXt7YLHyJm9QLBbo7fdrotzdzDGl638vKMmeqqO3RXXfebjXqcLAxkEJ0qv9qD3+VRI/9BW2rTuiZ35+0nqLrmgGc1ik8E4jGhXbtEW/5zQEjdiwAFrb+rZyug+KxjWdeTOZbwhUijCRFhYsxLImflPM0r7pAM4aXXYsgdinXF83Vou/a0YvdrBAEys89ZEhuPcrpbBzj9IeWT32V7Zli1cH9vY0l6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:24=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> w=
rote:
> >
> > On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> > <kanchanapsridhar2026@gmail.com> wrote:
> > >
> > >
> > > v7: Batched zswap_store() framework with compression batching
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > In case it wasn't clear, my NACK still stands, and will remain
> > standing until the feedback I have given in previous versions is
> > properly addressed. Sending a new version after a NACK without a
> > response or any attempt to actually address it is.. a choice.
>
> Hi Yosry,
>
> I have addressed all your comments, and Sashiko's. Please see the
> "Changes since v6" section of v7. I have posted incremental data on
> patches 3, 4, and 10 to clearly quantify the gains with the Silesia
> dataset, where there is no ambiguity wrt zsmalloc page locality
> because Silesia is an industry standard compression dataset.
>
> I realize you have objected to zswap_compress() batching that I have
> included in the latter half of v7. However, I urge you to take a look
> at incremental data on batch compression gains in zswap_store()
> latency posted in patch 10 and reconsider.
>
> I hope we can agree that the data should guide your decision on Ack/Nack.
>
> Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
> Based on Sashiko's suggestions, some of your other feedback was either
> directly addressed, or covered/obviated by the v7 changes.
>
> Benchmarking data:
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>     usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
>                 Average across 10 iterations
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>                     mm-unstable            p3           p4
> p6          p10    Gain
>                      12-12-2026
>                   v7
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  Workload metrics:
>  -----------------
>  Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
> 3,710.4901   3,698.1512   -1.07%
>  CoV Sys time              0.85%        0.85%        0.63%
> 0.69%        0.67%
>  Throughput (KB/s)        63,311       63,329       63,260
> 63,705       63,815   +0.80%
>  CoV Throughput            0.99%        0.88%        0.71%
> 0.86%        0.80%

The throughput improvement is within the noise, and the sys time
reduction is barely beyond the noise. Please drop compression batching
from the series. We can always revisit later, I really do not
understand the logic behind insisting on keeping the changes together.

Same goes for other parts of the series that I mentioned dropping
before, like the tree manipulation refactoring.

