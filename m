Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8589C606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yuek3NBt
Received: by kanga.kvack.org (Postfix)
	id A97AA6B05F4; Fri, 11 Dec 2026 04:18:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6F3D6B05F5; Fri, 11 Dec 2026 04:18:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 984E46B05F8; Fri, 11 Dec 2026 04:18:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 772C96B05F4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:18:09 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0170D809A7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:18:08 +0000 (UTC)
X-FDA: 85531150698.03.D451462
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	by imf21.hostedemail.com (Postfix) with ESMTP id 3FDD31C0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:18:07 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Yuek3NBt;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3zb8bawkKCBw2DA46JQ9D8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--aliceryhl.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=3zb8bawkKCBw2DA46JQ9D8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--aliceryhl.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796980687;
	b=Jww0RQ60VgBEq1FWknazCHwIEj67i/Lzg1+MT7r08cgRsQub+zgyKKhK3yo7uTpo8+eXNj
	mN54EmDQc/L5qoB75r7NNwfUdfKuuCwsYg3ya8WrX/t0Y21BoeRLwlhGSr2eJMmCY1gA5o
	6xxls24K4OotohKfM7MNKK0ZrYwyUgU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796980687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=INuTVdxz8hLkU/+M8WBMKAJ6foFToNb+sERulYqkFq8=;
	b=tmGGmqjAvHaJOytD/mVQsG2IHiDdTFLYXM7RUEO63g2da5fVWMtiELg7MVTiaz/cLyF/XN
	P8kpf2sYR3k93voiJl9F8h89/eKeFRgFVzjhynQgdxMzQL54UtA4C/CiR2YSlMmsutdzxt
	mBDYxy6ge9ruw0Anp5wyJGx0GlEsfBo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Yuek3NBt;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3zb8bawkKCBw2DA46JQ9D8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--aliceryhl.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=3zb8bawkKCBw2DA46JQ9D8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--aliceryhl.bounces.google.com
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so5022045e9.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796980686; x=1797585486; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INuTVdxz8hLkU/+M8WBMKAJ6foFToNb+sERulYqkFq8=;
        b=Yuek3NBtcfNEvE1G0+MKY0uA+QJ4NweTwFUtUPblkPLcC5x0fDOb2IJ0dqpfM0Wyeu
         HSz7AX8fdZ0EDihPJJV+7ma82yOOfEP7Q4JVpm2SKiT12Qs8xtlydpV+DYFijLIRg+aa
         h9qcq1EPbbRpXlVt03NhoZ+bGFzh+Wn3WijvhZhIrXG9aca0Nuk8XMHshG+RaertKnUY
         MR5NtcSHUG17wXXNdv2jm0osNXdioDoYYPhzszrlJ2aZWYXsZknXJHDKnO840wSJLwdD
         vTBZ5sD98616UudJxtWwDtWeXfFlPkPzWY5Re8Jax8hOoEx5sFm6s8bGPbnSqH2yTopY
         Ra/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980686; x=1797585486;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INuTVdxz8hLkU/+M8WBMKAJ6foFToNb+sERulYqkFq8=;
        b=lSUbnW+Vyu/NtzGpWjagX7fmkNkjSzeZFNJYz+0I+o/aozXj9QYCRnd7NEJ0mxdMfc
         OnWl5frAgsSB7+CgMnUju6wQL9xNvkeAlbsKO5LpiHkDu4pew0HFtlsCmRl+cBsPGhwW
         7A/ywLDTtJ56KFsTI4YXudx9WP/vH75WRL4480ABk7enkKFddioIl3rfTB8JUZTTdvjc
         sX8Z8WTumKSDBi8sZljOaNjm8IuIU3jsDFJk4JsJ1xPwRNHGAgx7KUcTalV7DEPbKEj8
         Ld1TLcUJ5pLoJCKZYK0tghQoIC2dYUjV3UnK9JXiHjn455pt/KmfAm/z+KOf1gonPoZh
         r9rw==
X-Forwarded-Encrypted: i=1; AL+hErFzcxAGAyzznQea7rYITZYwgbbN+/iVRmgET5AN0C3AQuH0e2uecD82uJqfH/Xj48LtWqA3G8Kq+Q==@kvack.org
X-Gm-Message-State: APuU4Z9//f9Kr4vNcJ+u0IKvINjKtBJC7KysqRhiHxVJ2BZgl4kf0G7x
	sn11TO1gGGb8Zwx23fHVY6hZXJ171ow6w9EGEFs3JUXS4qnrHCnLfkwYlCkcM0i145iEnFlpq1r
	8L80rk745jjilj1Nzuw==
X-Received: from wmaz11.prod.google.com ([2002:a05:600c:6d8b:b0:4a5:7d42:bd0f])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:11a:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc279a12b7mr25852975e9.4.1796980685347;
 Fri, 11 Dec 2026 01:18:05 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:03 +0000
In-Reply-To: <20261211074604.15011-1-mbkchelofficialdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211074604.15011-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211091804.81305-1-aliceryhl@google.com>
Subject: Re: [PATCH v4] rust: mm: warn once on invalid VMA range
From: Alice Ryhl <aliceryhl@google.com>
To: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?UTF-8?q?Nicol=C3=A1s=20Antinori?=" <nico.antinori.7@gmail.com>, FUJITA Tomonori <tomo@flapping.org>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 3FDD31C0012
X-Stat-Signature: xmhn9sremciyzd7s8c89kty83f74zmcs
X-Rspam-User:
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796980687-529128
X-HE-Meta: U2FsdGVkX1/1/4fB4pqvA+8Cnz3Uhhw5qYvLp7dlNBBD7IDZ+pSZZpXqtQuyyuowIztuKvnqkjoKiWkTpZ4Paaa47sumvXMuRfDy1dmMWenFmPGmLXt2J5Obfq641ghVejVOsjU2eAbS6avj3KF7LjKEtFyMA1FZj5Wu8dIa8vAw6TXJ6tRyXp1+pob4rCtNY1sBJ8jae/VBYqi9Ld2LWVKL5omsRFi/nyEPywRkv/FGwmhyy/0FCRnLd1RL4udOPNUo4Ers+Rlx2whL9+ln+iffnvW/ZdqBGTXsUvVVqT4DXdbPKg2lM8B7C0L2c8ViA/+vu2MhWrmdvhFzLlT25Mqp5YulxHDGuG+NsR6G9l1jr5uDpAln07NXojvT+mt9GPIgSZjlKexyuQL31phhK+v0AMMTSPwEGk7XYCwo4ZVdstiy3A4pLeG9h4UpMsDDdpTtZvHmGSD9B8nnXzkEEq8hyDywULSf6vtYWODRqPsS2tlGoV0cWY0UEbD88q+efGpO+XyUBzqNieWUmjHCkb7JBxmMfvQYtPC8Jppad1d6IhHiUqv139xz27GSmHj9S6mmyk1INt0XPtACXb7xaA57DNhuyZPwTH4elT+A0PeRB77MSegj0pp7luhe+eemwrfluF/Ai0/z7G0FHv0Xp/Fm+7uakK8QiYHk17cNX0ENmodm/nWwxKH2TbUpa/KP6YdveX5aB+4AISPHugFp2IsNCH1QWzUIkS5tOTqQ4eWM2T6bw6/XrKV6xutGZC0fVsC2Bq+cyXyY+bv/wGad8j16vfpsX/U693HbPZWvxrdxTc3RQnixChcI2/NImRgbbthVzIVBVCDhRNbYcsl3R9CXkSn0EXqeVgybmVa7J2lCA+pzK1GEnZ6anzu/zJZPCA6tb8fL5+UEwcrwgtRU/W7sIk0pySLeTRtpqjP8YtOaiPdftJWS9yAqJT7S+AcHmw0pybrfcpoDmXYtEn8
 sYGgDLoS
 nW9uYKtkdWhI/2v1P02hABbbPEpd6LxM5z0AuORdhZ/wzvMsXM2nEk1fjN/hURPlUhtsl1agLAcs0kDiXPvJsCV+/1TOEsl1TtsvyqH0Xb7KuPwAooKQHT92eF0OkPUuS7Z3PnBkYqy/GqCLFTzrAE1ZAuM2/lbh8GJ8bPZ24RRDfdiiXx0Lk/0HWu37SunrQqe0/sjdtEdivL3yvb5LuKY4VDtu0XM5yCo/1qaZ/3tBHgfKFl3KOB48X6/R+foAO4Bd1GCe8auy4SniwsHOmwacIe1FaCFhGGo72YeBWXmQ6CddmfvRaEHcQGEpAj58P7qAS+2jpwVNRchpai6cF9WfCz7MdzbZmfDJgioH9GTSkrXNiNW3+xtCtV8jSyq1cFQ3N1/9/NbXqj0LpqThwZoWxFEEJ0LfgtI+Odb0bfRj2eWCkEw75s98QYTQx0A1tKTDy6ab8hELMRpCbr6n1TKeP1v5kcz+zQppMqasn5PyxzRnoLNZUIedigXDYcT+UhuVQmGsHwBxofaGgKpqJwkScdf2yr9SFdY5z7FAoxXH0SOxUV4m1/aABK3/lJRKSX6nuyvffEgtvedQ7Yvp6ya//uPgWJ6TTcjIOVDUUXjPrXnKmN4AYr2QkCInP5ZWK3xXG9+m+iQ1k2mHMTEq27oG2Z4G5DnG9r5s+kI8GWXyvaxCbC5mAjbQbitxwGxM2l3kEXcAOIIzmhkSLjW2g7noR8T6OKIYkqYjq/uHrJOtlaZvvobhvHY6hkW/XN8dfAcyjGjPj1/mi74fjES9ee8QADVpOd0QwdlhzE3nzljkjp+EI+yNFWDILTu/lBcWUpu4joFbHgchPowSEpoMYdxGkwf0qolo9jzItMiWLygQ+oJBsDJbd4Fasgq+BNxj6Ety99tqYXAUePVxuEzwbJ9GWIFHPww11ScGn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:46:03AM +0200, Ivan Tverdokhleb wrote:
> Use `warn_on_once!()` in `VmaRef::zap_vma_range()`
> to report invalid ranges.
>
> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice

