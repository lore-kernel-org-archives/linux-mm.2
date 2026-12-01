Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 676FE606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Myyj3r0e
Received: by kanga.kvack.org (Postfix)
	id 636B36B00EF; Tue,  1 Dec 2026 05:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60DF26B05B1; Tue,  1 Dec 2026 05:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 524966B05B2; Tue,  1 Dec 2026 05:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C919D6B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:25:01 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4AA081C4849
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:25:01 +0000 (UTC)
X-FDA: 85495031202.19.A7D6172
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	by imf04.hostedemail.com (Postfix) with ESMTP id 84DD840006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:24:59 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Myyj3r0e;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3eaAOawkKCFQw74y0DK372AA270.yA8749GJ-886Hwy6.AD2@flex--aliceryhl.bounces.google.com designates 209.85.128.71 as permitted sender) smtp.mailfrom=3eaAOawkKCFQw74y0DK372AA270.yA8749GJ-886Hwy6.AD2@flex--aliceryhl.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796120699;
	b=Wzpfhz1HaqZDoL/eFQtayVi1PSU9n9d2jrOKVNNNtd27QWlsZW4rBXdkvd8jKf3MwkVL1Z
	u8scXRLWKEIosIOH0kPtnAjUWGRj3Il/Y63D4N7q02djz3BkF4Iq5qX+QsLv89ImMHmKbL
	Y7CIjX2/GMc7MJmGvR/QQRTE+Q+BzNY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796120699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EnLCFMmBLGv1O7bBgrzCEx58mEFhc13SmxP5aIQGIYg=;
	b=DwPKmm4cnvdTmdH8d5RbfDPawA0UQslV379LDcIAPXbXy93DHBzCwSJ/w3uaASGSbZ3Vw1
	+ChJMfwXWAyd8NK1gHEEXmM7hFFfg6n6WlP5vU39bSBMiJ0/kZ3PuSG5I2MlzordAWKXbx
	9ukN6jUbUKoJoQ9b9fdsuJ1bY5t7Jgg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Myyj3r0e;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3eaAOawkKCFQw74y0DK372AA270.yA8749GJ-886Hwy6.AD2@flex--aliceryhl.bounces.google.com designates 209.85.128.71 as permitted sender) smtp.mailfrom=3eaAOawkKCFQw74y0DK372AA270.yA8749GJ-886Hwy6.AD2@flex--aliceryhl.bounces.google.com
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso84659865e9.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796120698; x=1796725498; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EnLCFMmBLGv1O7bBgrzCEx58mEFhc13SmxP5aIQGIYg=;
        b=Myyj3r0eXMZ8BXBccE8fSIDAnoTxInI62W2lWFDjcjEGSsHamKZzV8qiu3OVjQAqI/
         Orh+6JxG7NoY9nbTWCuAL3bkPu9EZ+2F7v+MgyW4Eae+QDfj5jF4XDsT9Nz7H/l3Fe3g
         UYztPRneU1gauI6WNszOG9PGPQ/ttVQpHgnnSTLbbKOqK4cNKksOgLl9WopdpCUkyZKJ
         D/gsctsJXbjGLD5rrGGmJyS1LdC12CrRWk1vWXEdU/tUmcTYF3BxA95b4E4QLPhkA/Y6
         XCtdH/lRycr0BQIX5F+negCM+eZzT9VXfAo/k1qNNpDqprE5hzgfIM/ZtSI8oobyh7Il
         SqWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120698; x=1796725498;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EnLCFMmBLGv1O7bBgrzCEx58mEFhc13SmxP5aIQGIYg=;
        b=VctJPdROklSuWwo/QFsqRoaJRp4KqpGI8SXE0MzG5zPEowOnYi2A8FXuH60skohUjC
         gsi5P59/0WfAMTFuTMBxjW6r+ah2nVV6MtePT5/zZ9/s0sqP/SVCyjbSrVvlUn2I4Rf7
         AeOyxVFQBSgOWFwvpz6RkDydY6ZoUJ+oxrRG+qsMLcaoL7qsMy9RuWDQISkclJHP5iNn
         majoD5wqy2aV4uNYVdpnbJw67wOmyBekXT2fem7Z6th4PSu5zJGOb8qdR+xPwMltiM6P
         Shi+wqt1eNNPDsklikMKOZ3L9v3itKeuFDmItsJ9g7fsrtngx25Eq2Ai5RzSOR2My8VT
         7j4w==
X-Forwarded-Encrypted: i=1; AL+hErG1P3c+jA9kHdRPVfUbtDaglnX5wri8iPhNez5oPDpVWPxgxALcuM/T4FB/HHCzhF/S2V7bb9rZGg==@kvack.org
X-Gm-Message-State: APuU4Z+B5GpvOzjnlZ0obtdL5+XNYojx9gtfs7kiIbv/fSdQGNOtrPv6
	o3UroUKazM6UsY/TSvqxq/cFjyTIOu95lESkKTSkZBRrnIWDOAFVGKeFqxXw/qY1hcHZDRTxYKH
	fpN3JyChTYWmZL18CPQ==
X-Received: from wmcn22.prod.google.com ([2002:a05:600c:c0d6:b0:4a1:f1e1:c6d6])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:18:b0:4bb:abe2:bbce with SMTP id 5b1f17b1804b1-4bbabe2bcc5mr271560705e9.29.1796120697677;
 Tue, 01 Dec 2026 02:24:57 -0800 (PST)
Date: Tue,  1 Dec 2026 10:24:56 +0000
In-Reply-To: <20261201.110643.1613182710699989646.tomo@flapping.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261126145257.192636-1-mbkchelofficialdev@gmail.com>
 <20261130141543.3699023-1-aliceryhl@google.com> <20261201.110643.1613182710699989646.tomo@flapping.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201102456.1906311-1-aliceryhl@google.com>
Subject: Re: [PATCH v3] rust: mm: warn once on invalid VMA range
From: Alice Ryhl <aliceryhl@google.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>, 
	Miguel Ojeda <ojeda@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?UTF-8?q?Nicol=C3=A1s=20Antinori?=" <nico.antinori.7@gmail.com>, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 84DD840006
X-Stat-Signature: og4u6go5fhmoi65nfpinmtf4ofrn34xk
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796120699-9717
X-HE-Meta: U2FsdGVkX1/QDlOAeihOKrdj9+mUSGaynbl99SQKfNuOcvg02ZmXRYDc6uBgkjmEZEyUJGvIOl7MX4uUT98yjHKm0vZWgnMxi5oaBkh3cLGLs/fGD68uygHTBesmN3Lt2hr6GUDxrVWscHNvTF41t0tgkTdc+h5bSN+VMZY45PfIQT1TncWhpSIW9J6ME8oiNLi2NXL8aFMU0iUMkXXlAZIAt/EUtrAeicHsXL1gbcxhZMEQA1FmkHHgr2yeV4CToYF9ydbv6cyGOv2Scly/uo7AuLY37HMJrty7Vol0f4jxn/qxTlz36CiYgKmMSXBN2r0nnI686vOnVy1c9NLSy+sqhwyJKOJt4tVmcY8IFkjHoZWqpuwRZXFFL1dzrhBYZM1Yon7ow1YO6n2bYFqMLoKeZdxuim+mnwRbGDsXIcyX/vWjHGLJdhbKqJyHiD0UJl2ItGTeU9fz1br/b58cG9dSHCqcIzq/urjyQkcb86K5/q7Zqujdb1tbf1Wvsmp62reeiepIDPiIDOM2gS3Cv6fNlO9vdOlq7FPhIhv+5u985DK1LAYfz/ITyI0tg9X0HedE7BmfeBNAkIB8YRBWEwSzKO9yo1x2rckxjPNfAVfnJprWFlKqfFvZFmpfe3oOPeWF+im2kO+GcRMDhAg55TJBCp0hvReR2KWyyRmKfoR9un08W0Dw6ColpIAkN47zDJyLlXkUvSxCzUnGKLWgGjirFZEmKqSvSiWu8wpokKEhDcO/2lKaEWgf3/zzasrCxKyZ6CTYVZSuZDtMzH4WhljJYBfE1PhHjYT0jQ0cEqufgEwan7lAvChWhUrzNVbU6HHs6TO72x2NVhDzA8p05SPw1O9i6T1Y6rOofOs3XORnyf/pEYdWDvEzWhiZl+tVsBit5I86qAWAyk3z/vWXj1d3HxZ87p0zLOl4ZLZxAcRyicG1/kUjeTDvSuaB/IzubIwdwp75nmtLiNfsX59
 4+3sO2V4
 QY7pT9XHp1xM7hsUFJQN5HnSe22dHsMUBSZ757dAPoyJm630Dl/S9pq5S4Jm/F2CCdF2uolSDRW5Qy1Agk/1mJMlgw8UEc2p0nYE+rtW0FgLlcFf794g4k7epDFlFra/TqOmaEOd5Ne6z5C1DKBm+fOeiIq9vyg4FoNEd+UJPMpVU7W0OIX2j7d6JcQKJZrWrYiSAhV+Z9kVM0AkxxerF0vQbMNqR58ikurHlWxwpgP/hRHnjsCuFghuqXx4RhNFPMLnlV1kMzOu1qV0ZLopJiQI7yNtphm7q0WR5XYWYhIfM9IWQYTYAvSllWy9E66mLUwx7PTgeKSvqdFMBltxBHG+KRkS85slGZJc1ilha6zUnrTsgnplMPZ9Ngma8OF9eCPMDhIM+xDQjKCOyGuvOZF/+TNvqACywD07t1RK4usN7oMvQQVNtCt/gqilpMkSCekWxqVZfVh/ZgUm8nN2jjK58E1SlAFZvBMXJhxqusQyYLHBi+W9KcELzj0b2GRBOBrDqC5z4qOI75aMFEhHeSD4lVfJfaea5m8twXma+WFlA6eGGaWay2Rpzs/0vgrEr+YImSOt20su7/V9ZU2Nb9Ap8KbS/CU3bcLE0xmpXtferfULBZj2lX8uE0Fw/Dlu6K7oaH79tUUDcFEnMKaI4EbOdzXAdx/zWduZxOs9HJa9zpagpzLxYa5CVQtydk3YlLiZ9jRdBD0Ernufs7JcfKYwWWGoRRj0UsDRYncZCa3VeTbpnWAX/YrKQX+bQnx6EMgzGELfVwaLJqeGGsMbjb2GPqtRAB3JGiBjVaPdbRdBOOewXmm94srIUqcKXNGvNA784Xy62Si9YHUCwUI15ccdgWR3jV5bXlkFPKWsJruCQsRXT2Xbij74rwlyRZWUjsxyduiC9ov3B+FdT2hFMQCYyNjAZ3NIgRzn8dwNLeTgpfza2Avdwlbsnp4rQPbljy2E5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:06:43AM +0900, FUJITA Tomonori wrote:
> I posted warn_on_once!():
>
> https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo@flapping.org/
>
> With the current Rust Binder, a bug in user space could trigger
> WARN_ON_ONCE() here. If a process unmaps the tail of its Binder
> mapping, the shrinker looks up the vma with inner.vma_addr and calls
> zap_vma_range() with an address outside the vma. I reproduced this on
> QEMU.
>
> Shouldn't this be fixed first, so that only a kernel bug can trigger
> the warning?

Good catch, thanks for finding and reproducing that!

I just sent a fix for Rust Binder to check `user_page_addr < vma.end()`
before calling `zap_vma_range()` [1]. I think it's fine to land the fix
separately from your series, so your series should be good to go now.

[1] https://lore.kernel.org/r/20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com

Alice

