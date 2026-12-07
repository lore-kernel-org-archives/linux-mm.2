Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D739F606A33D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhnxMbI8
Received: by kanga.kvack.org (Postfix)
	id 72CFB6B05F0; Mon,  7 Dec 2026 11:59:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DEFD6B05F1; Mon,  7 Dec 2026 11:59:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CD336B05F2; Mon,  7 Dec 2026 11:59:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 39EC36B05F0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:17 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C9D001603A4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:59:16 +0000 (UTC)
X-FDA: 85517797512.09.7B80BD8
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	by imf18.hostedemail.com (Postfix) with ESMTP id AF8FB1C000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:59:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KhnxMbI8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.167.49 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796662754;
	b=dBtLKr5o2B+r6SnIomTfAuJqcXD1bjhKaK3Oemby5FzQfQZLGx7jQRhNNMD5/E9rZPahuf
	SXtioip3QXJy1WaawyZAJDXvBpt20VotUDk8LQtcAJcn81E/4OW5FLyIcK5AtaFXGiY8eB
	bG7+63S+sCL/5+AYOpueYlfpV26UCD8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796662754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
	b=TSRN9P1fCQO6OQxc4tfixQBygAYxbFmrJoZpO6SmZPEZ39WaEysbZgJ6MsURJV/GpC1IDF
	y0KwrYs326BrPnPSy9MJvTwusRgCkA4byJLfeEGlfCLXV1n2cr63wQHSPOdO7fEpkWe/8K
	i9l2Qt4bYLcEQvlkI5UzIxR5h7IZmUQ=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KhnxMbI8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of miguel.ojeda.sandonis@gmail.com designates 209.85.167.49 as permitted sender) smtp.mailfrom=miguel.ojeda.sandonis@gmail.com
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c335ff4666so186941e87.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 08:59:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662753; cv=none;
        d=google.com; s=arc-20260327;
        b=AACmwsj80AHW9woBKH9RQFfpmEzbQD21c9dlwiDgKOH/buTvYiVwp2oMG93n42S8vz
         0atgxOik2I7vPBEoSKcCBEbx4opaeOo43cs0UBwjUoLdB+O7p6g0f2v5VOZJxDWRPepF
         QnHQGjr38N/pZUi77s2SYS1ucqZJ0xqd7KPS+IFDua74dk39jE/hJ9OjpinPxAi3VT6N
         /CyBmfBRhGQ6A33K1nUunMkMLd80xxgLSYcayB5gc3OXn3iECF+7vskVl/ZT7UFfv+Jr
         IKyjAAWNPvsgfITXA5+nnCshr1tviiwwBn4yqD18cm92ru02O0XXYmqqG1IDUkLGnqLj
         UNdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        fh=PVPYkBYQcHCfWzcgMDHzhvoRH5BmB+WsQ4J/3lgQ4h8=;
        b=B1ylXSQjsjpT0iEQ7Ewq4jyzETzGlxg6EBKYKY4GKbS7vtMkjpPkvLjif2PZ6kyP71
         s+6a0IZqxszbERu1MWRoKPpMiqRVOxfz9wl8wcZkEFqm9od69PXGSKx3O32FwaSyhTNF
         GSxG7mdSQBjAYj8ZZF6rMS49OJvghp+9WT+qIpFOa7UL0RG/Ho5xC20Drp0GsZnnG+D7
         48eHIgwgEOZX0xNE6ZUSwWUktVuOdU/N2luBEZThNf/DyT6/g31K5dtsCumdKjxcM2RC
         Y+bYnlgIOmkCvHBj/Jio4cg7ysryufFXzOqEAdQo5G1hTXETbeNTIGPh836S3V8UIgFA
         fWHA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662753; x=1797267553; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=KhnxMbI8m6e+Dvh4LoslNrrHJV2hFGoYEvxg5vDfomAQNC57T4MMdxV2sRad/pIaNO
         x23mXvpkYcaeKToChQ6qkIDVfJX37LkFyt5zkc8E5hzUj3MJ8zTODDK2BEGiZvW+wPJ0
         j82ZM9oHI3VxniJJOd3DAnTAkCAIaGWEDkn44K47xyiS8owUIwRdXH2dcIhruv1NCrH/
         VAWkqWHp7u1rTxKoWLLq2jgz+42pDWiPis5QJEy9ig0Spnf6YAH3WhO9hI8I7fGtNnxT
         8Kf1FPZ2EyxH4blpu7qCVvhDBL0Zg8Br+dzBTptkBkNwPWg/z9k+ShrFZe5lZ+vRJVdq
         hInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662753; x=1797267553;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=T66Auw+ToDLHEJ1OU9GBl3iRwpnnX0zju0vrVwhlhraQRjLFRu6Au4OJqs1xevU3Ud
         ONdxVQriJTtFYaJLetdTYSVzCE+qupKlgzkpV6uyyjg0q5ijWVBaBJNlsUMAs2R9CK7t
         CEFjopUVDKUuXPQ9Zu9xVJuHFQcBgtC1gN7m0IJ5xwfbpbgtQrdXHYQPPQKO1xmeSvv4
         y5FTobdRmC8532e1zh3W3WQxFQ2CgahQga0HgTBXwV06d6Zn5p/A8leUePzHq+8qAt5G
         YU0Qe5lY5C1c7Au5nmOl4fv5ph2hzyFGJcnOMS5Ga9UaNDG3jqGT3LlvqjLwUQoIoGfS
         k+pA==
X-Forwarded-Encrypted: i=1; AL+hErG9ZvRwXXPkZZzaKa0TwslYDeOit8Ca9Tzvs58LzTSSrVW9VzY+MFi4kkxPcc1Y0AQPmbPOj98ggA==@kvack.org
X-Gm-Message-State: AB4q+uEGWLkBaG/U7/CIH1UWcBNGCXPz5FIJHNf15UZxPFwqGbdZocnf
	JOz+4L8Q1zq8QVVV9WqeiRpO30gsob7rhLoOdoSWyJ4AqANhTUT6fvFSPo+T1mkcuM/3RWa/Ard
	YJ1wzh4nRhQ8AKTWr/RPSOFrpQxFTmAs=
X-Gm-Gg: AZFdTZc94mPZjE9Jzmk4dR/XbysSN+NJK6GUrtIzJdokNbEe7zW8ioUstSeyZOzc5w0
	8NMkdYdprRL9Sz9h1NOSluoJmGJONiAjJEfgkZxL7e9SPdlB3zZouJ0sir/9xlhxAcc0qAN+kNE
	izggGoXMQi0fTiZzO0BLPp8RaG7KSeOuCIGcoc55WL84wy8kzxUanWd2Gb9xFjR5Tsm08/u3KEs
	McCVNVZ14fxG3Pp5dztz82XNUnuQfFAnqE9s3arvBM3K6wN2SPjefEszGLPFfMWp+LsLMLVP0d1
	VHMkMw6pc5IrrWacnJtEua7UPoTNC0pQD68Chw4aCO3a79uqjgPJ0gUgRuhR4wc3hrd3SAQ2gA/
	YgJIPpd6p4WCGAHyhZ1ohBZ36cE69JoZSLsbem45c/tTq0oJa4fWvPCmNtNpoWdtN/N8Z35CsGj
	wRpsI1J+3CElLkj97pMjrEeD7dTE74AEbfOqlcUNYm+UIbzlgCuAsGxsqIQ+DMAKZaiXiE6sJHI
	OuNL0YfpvvRtTt1frmyMEkhyFwhpjekp/pEkJiN9PxXBFleQRH2ROnI2ok0o/KJqvrN3Sas3dWR
	++SdbC67l05FP1M/uA==
X-Received: by 2002:a05:6512:6203:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c399e390ecmr1193676e87.3.1796662752652; Mon, 07 Dec 2026
 08:59:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
In-Reply-To: <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 17:59:01 +0100
X-Gm-Features: Aa3M54r-wdpvWN4lGpCsYi9dbxOzzEa4qcovoexXcq-JFCaFofej-_a7W2zYduY
Message-ID: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: pt3ng8ndts54bf3i4ji87ii5hit6zb9k
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AF8FB1C000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796662754-617026
X-HE-Meta: U2FsdGVkX18mgrOiyRKSJrkvcrOEoBWICSC65uENIzbnB1Xe+ZAgp/ZxI/FvBBFwnk7NZ0eymN6ghHCkngsKWg2DlApzJ0nfnOL3fDJMzI8pEH4Y+OMNeZ3Tl2uqBpjLOpdzzcoUMMegpFE250M+PObEVZ1ftou1EJrQ9UdEDgSVU5AacBusYp41HLaAFQPKDlFisro1ywz403R7X3l6UxpZzkXeKn8qorKGc5jJ7rf/zKmrjV/lzl8888NscdBvqEZoUPFkbZeV3Mm2RIRmGBq96qKejYqMr6ps2m8baaZTQo6vM7BNGy+N5zIAgJ/LVNhEoJ5hezM8xZzq009BV590i0ZylD6RaHeJrKccMOk3qlqz+6VrDBJjZhz//TBhUYErQuAVFW4FAzAjhbOZTonrs1CFYFwuE1lb8TreOZwbXNksW3wtx385vD6Tc7dwztTiUuU9t5okXDT4LeMEo4D/H7RrIsQfm5d4ra2ZRzPzLrcsiArFvJ0yBqtHWAbKrXy/6vRrraSJwvU/4I7SqzS1c7u/J+iY6sMGzluM8L0pnZRl6bohsiB62wnS1n6qBdPgDovjT/CwUAdXCDix65Derr74iKeIf5GJQDGwAnUqmXa2ULfPupGlumzAMl5dtpSY/Gy1e8qBUN6+Op6NfNxhK3aseA1xJARrquvy+X+jul3+77nRV4C5zTaftUZS7lQGlRijJJs4Mi1Nz7nNhBId6y+fmj8yPG0MRh5gjfJVeBQJHIqz2jq7RpG0kpCGOdM563zD3+4v/mQSgMLp4bHJXV5Bs7AJw8RnOE1el+jrTVMuyPuYyfoRgQtehrawM9VM+3kXjycTplTBDtTIGxcYEdLQ1U1SYkjhL1FuDh6ZO5yFfCwLRg+kQ6ai5eknHzVyqMpJsSy2DsAzIQbZwkjwly2PQpEZyTEgfOyjTN2k8krNM8xk3jjySN/BzIMfLXBAAfs70PlMZiFXygA
 J5NyA8q3
 CLjHfi+fVwbg1p6bvOTeHHaQqsCmH6qDz3LXUMyA8itWnYoLIZCR2N2XnZfWNKHx6raAL4ZDDU0N11LRPSXJ6EjDSnFv9UYgFMldB7k2mx6eAFVkM2FtkJB5QqNzO1xxaAWek1ZgDEp4rtSDqxm7Ej+xvsCJ0lF9lP2PuzDe+fceU2s4ApFqLlmskXEwZ/QKXq6uhbDIlQmgWB/RX3uwlS0+Oezhe82YFz96VpWk8rDra2z1YSg3Kvqebok5Kn8pzrFmtOXUGfoylxCOK98Ix2hjDxgZnhDHDkCmzQOHwRy1rVfvJkyVlwATkx6bldYMVjnCbvsox8Zsy8qkk5eMubNg2JqI5jZSlmgdxB5KQ8K8AS+ep7q7ce2XzqKAvqS4l41rfAoFZQ6peVjoNjeJlS7HlMyOdSqXVMsGiTDJdYM+4Onn0PfJTfktFUiGnbT2lX47pvwwh3cQg9h6K4sqSOv3R9MyJM7nkNUZ+NuLi7H1qc8YAEoCGT2Gr7Kqf2Rpl+x2vlFfbf8qCt+n7DdzvNAg2huffspF5Olqx8OeqQ24E232ucQbBcsrQ0iKzg6LBEB68adarf6+533wYxbW2E7ktgkn5RCRTofoWiDXWFgvlMdcha1o9C6Xbt/F3Z1l1Forf80tWn1CSVhUGMl0syaWT4HDo1l7niw063HmTFx6ethY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:33=E2=80=AFAM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Would you mind picking this up for the next merge window? It has been in
> next for over a month with just minor conflicts with other trees.

Perhaps Matthew does (which I think would be ideal), since there is
still more than a week until the merge window.

So I will wait and put it on top of everything else I will send if
Matthew hasn't picked it up.

Cheers,
Miguel

