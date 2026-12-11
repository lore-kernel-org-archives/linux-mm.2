Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14B77606A682
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2lROiJF
Received: by kanga.kvack.org (Postfix)
	id 2F1176B067C; Fri, 11 Dec 2026 02:46:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C9426B067D; Fri, 11 Dec 2026 02:46:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B84A6B067E; Fri, 11 Dec 2026 02:46:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B8BE36B067C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:46:15 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5EF671C4381
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:46:15 +0000 (UTC)
X-FDA: 85530919110.18.C5B8F17
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9B808140002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:46:13 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h2lROiJF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of mbkchelofficialdev@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=mbkchelofficialdev@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796975173;
	b=o5z7BNRbWwphgvvzefDttL26UNliGuLEnpa4KszrfJ6aXjYi4OmNC0ZM63oSimMo9Ir0iP
	ZhC98M/9Qs6gvnyGJyUg3q/zH7dL+FdXqrBJZLg0BBp5M3ZNkLSCgo58YEARshQJVsPuN4
	vo63ZHr1liJEPU6B2Noc+HBc+xQqMT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796975173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=t1H5AW0GyMXVDajymd0EccivNnYnu/kZ6hhFV/hitck=;
	b=7Og9jS4A2Hik+dcpxkq/ZC48VJ3Ton63Z7je/E1eIH1loeWNVARtQr06fmgfjZEqPImgm/
	Z8RDkM12I1YAMGnV90kxVSBvOY1O6r3IQuEh3WT4oeZP4suIld8pqB9bvFT7BlbVW90CdH
	ZgOFw2+Ks0p7t7TsdVPbOz9MR909SjA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h2lROiJF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of mbkchelofficialdev@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=mbkchelofficialdev@gmail.com
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso432245e87.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975172; x=1797579972; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t1H5AW0GyMXVDajymd0EccivNnYnu/kZ6hhFV/hitck=;
        b=h2lROiJFJHgWP7W24IRMNH1uLJ8Jlx4kN/Yol8VLzooal2yvUwZeEhkIDV88xT6x2C
         ITDSWbwovMeXUB6lG17Pon2/O4J6x7urozt0Mak3PeKBBruFLDK3Y4W671BKtvP9xOQN
         WO9R86Gk8PVNwYnpqXXan9prhd/OE04cUrXnAA5D9JZoPLXawSaqAE2XVyt3IfUvXBbc
         yDO6/DzW/GIzIY/P3VSLPzduNxxR9tiNmdTwZsFglkKd4VX4dxywLJCPGkOCqhN8ceOQ
         2F+4BZmo98p/0LvpcQhNJf8hpRiDKviIVcsvzxzMIstm8abDIkPASWZhnlFC72BMNpdC
         XSZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975172; x=1797579972;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t1H5AW0GyMXVDajymd0EccivNnYnu/kZ6hhFV/hitck=;
        b=fE2GAadSSUPbl4IusKWyOYNmekZAtfXs/3BY+VdhoxHE5Tsth6rzsOMxG6LtRvhTBi
         BXplVYgy9U5ZChXpC06xpTiJ+tzM71nc/Cpjq0epRc/PFPpbloYLR0IzfYb1BnRXGXou
         Ya3ZpHeNJj97puNIMDurV712IikH8MH2/6hW+Nnm+dzuGxn2rtPOQIDOEAZH4PiG1RGW
         s8YiaqWtcZflWX1i86zw9LZm1/VD76zubYT8hhNiU8sfr4rhclEN0thXVGXFQZAxbLMN
         E2SCmQNc7uVhm09fQerOVfww0Maw8AgiYEVBvLTdq50vwtvkSR4eaxjKaO8YjaNkvLvI
         U8VQ==
X-Forwarded-Encrypted: i=1; AL+hErFoOPMbw2kb9bzXhWw1jF0tc8iWtwOpD+bI1TqD+eqHbnsu2SzvbFHvRrnN6TjiNvgC9/BglzZm5g==@kvack.org
X-Gm-Message-State: AB4q+uG34bMspGb+DfxEHKLeYwj0jtHsAHBecyWT0F5jTiG6KFmxroLi
	8vAb8YNxLmFiJ4GdJGuV4kaBjIeF3UHrOugcwrbSm+El09a/Y077GCuQ
X-Gm-Gg: AZFdTZfeqjdRgWvnZGGysNzRQcXA+7kMOOi1JaY2sXyJibqdVAILgXqYFvB9tRrpVV4
	Y+vCkjqeNyL+tvr+/CCPIoSs1HKBdPpra0xkCI3/3byLvX2LFgTd4/mdfvD+L9DNmP7SdmUTBGD
	QW7FkRWLRAyT7Q+MM8VZFTX9B8SRwwlDFhrH1MfsItWbdGY4oqE0YeBllognW6jTxZICeFNIU7M
	VddsLUshnv1yaP8ip4C0c+7wJRxETmtSrFXv9zmc0ksUQnXqV4TXVKv+S4JY83oPqfYBmOiArbr
	WUW+JIS8hZWKfoAr/fh/IPOA5Hw5z9wMXCuIR0Yj8cyce0W7wS3X8XqOtY5cLgs91e5XRMYWL4r
	vVkZ2PhvfO/31SXeP4JKfZ62KItIjjr9++Bu+l2fKx6cbI8WWI3jlmi2jMBo6mL1+XMdjl4oNlT
	HFsFwBmT9FNvSD46WnoR6gUwGYp/KhT2rdl3XD2Mm6S+HRnEJjF+XMeh37Y3EH79uzt6Lj5NNL1
	ZdF7dhRg8X1ZW+EeyXjIOY1cswKDHs8iRi0KZcTsu3Af/5U5dkJDmWIelc25QLTmEs9+K5MrHM+
	ogXJNIKsznwEu9fFco4hTsPfRg2nPu+yBAiQ
X-Received: by 2002:a05:6512:3e14:b0:5c3:a00e:fa01 with SMTP id 2adb3069b0e04-5c5055237b5mr334333e87.26.1796975171576;
        Thu, 10 Dec 2026 23:46:11 -0800 (PST)
Received: from archlinux ([194.28.181.64])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5047549cesm399020e87.5.2026.12.10.23.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:46:10 -0800 (PST)
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: "Liam R . Howlett" <liam@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	=?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	FUJITA Tomonori <tomo@flapping.org>,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Subject: [PATCH v4] rust: mm: warn once on invalid VMA range
Date: Fri, 11 Dec 2026 09:46:03 +0200
Message-ID: <20261211074604.15011-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: qcf7mc9uki3a7bfou6mqabpuerfqp1mk
X-Rspamd-Queue-Id: 9B808140002
X-HE-Tag: 1796975173-941852
X-HE-Meta: U2FsdGVkX1/v0QTgS7RYLTbGjKIBbHN63eWQH6ZFRv7rhNEKcsBy1gheoumTSwa3lXJ+K0ESkf+tE1H7V5c0AlxLyiUTm282Ssfdjgq/4t9m/OX+FOSYho6dsdZ7qHo7lY0z3IBLK8tmfLFS5CrI698DHqfLjqO05ONO/qKAmlKD81V71l4bs7KNRrUe95B8bdGeDv3E5KpjGYtGx28og19gvU2/O8HUyeaFbl5EDRMC2ap1c5nWUYzmPNnbctRqsYmFfNKcuxLXxyc3g0Ol3IXSkzgXjS0JTaRPa90kluSlBKpGdjIZFQ4A8zP/9PNjb21jiCg/L96mfXgAX0eSIiadz3uQ4jAG1leJJjBwdyhLhFWBo/T2r4vg2T8HIqlT0WuSoe54v8nrhWf0968Aipsd2y2NLb9LIKmdii3hz8OQTNo5GwKksUJBRKI9mmH09IHHZ1bKDJbXMQEBQFSM5U9awfxq6DIz0Svecp9PR6gMALQAZU9Q0S6c+lYO6oYUAB5Pie6n4qfC0fh3jI4j3p7B88r95c9o0WesfAMFXhavKwEC5EdmAw7MDzRphHrqS9Eq3NhOfWggyi/usuhZEDzaC87ZpsCNoxN/lmRi6QJLsYfPy+vYKMJRHzviZf/pk49XErt9eydc23xXR6eV6O9Hke79d8BD6b1PU3s7Nxs95Uky+lU63gjpGIbEcOaCoVcaN0rBbrADmyGh0t2Ky6fer2+SMsFulyKLDQil7/R2OZf0Ly9GF3I+hfEjZhHODg2uluSFMjCdK7ZMdszPWOT+6gCIj6/ejBmq60nlRkNpGcfI+7fEAlD++19zxg4IWSLtHvvAKkBJeAKqEjfRK+q/WkypNIO+PEBYtoCxEOzYMNshvCUbDVFZ+5MXDVfBahlCuOlldX/ZoUmcmPOk/9jk/oOGACiVkWw6JTb4lffdwnWxt9vGFB3d5XdDS4N43/mAbjyZSTgGTVcPhB6
 Hw8sukkw
 44UhNvxYXUF9R8gQCpWnBRaRsqdkbjWtypGewOwoZ6VpdamTufBoZ4BWcMOe46kGmtXiUgnJD7S+V2aW+TgF8p3PboyFTTXXYRKd7qL4aqMhgjk9v/3KjFa1rZxaQgemCoHY1XydIR+BI3tRBB8Yqgu3zrN7AGa8kAz8cvzDUhmWLh2jO58Vxdb+k627Rx323ROcblXIEvglcUZ9Y2jWRNFrnc3BaG2KNaeiyy9KztK8UoraTZuydzfI6EBKzLYvm+FmRLCQWgktx4/GmmqEweVeR3/dOqKJd2loebEdveeec6kphH/R0mdniIn8P+X+divW00gedj1eI4IbHmSl/bYa23x9m3EMSSS7nWFctW/P0tfxXTpJdETONlGMAfU6CSQxvArtK9AH/IgabJCWhqsM5x4pcaZ6BV5t0P4BVCxvO1qscX32LSyU+KYrGFFqdF9CWqve0qL6Dz6vqmu7DLHDnt42l7HSMzu8NkI2eui553xRD/YuJk2YjNmocJ60PjZvUJhk6nm2GZMhY12cT051tW6xeS3wzqEjr1sedLBaD8g128DX1edXxyX4noi6cR8eBUimr4HabPxB5OJap8BLeLWIF4jo4KgEP4mXI/oyFKodf/BgtjFyY7qa6MUSJsnNqNyDIS3smz78r8iCLfI9e4rnU9dl1I9cwfsD1YEpiUSS8sdMdKki6YQU8ghHUGn/GymmKbpfYoDaLhi0cdEzQ8VcYgE+8CVxpwHCQUhhuHpPkiCW10gJ7J1LP8/z/rmDrbo2hNfUVXsjrj3j4lzhvdECQ8iYM/uYX/defOuwd+gBprTtK7bLNy7zmMmlqzSUzOFmo6XUCMSImKsAMJUrlaoqLnYwHB3fl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use `warn_on_once!()` in `VmaRef::zap_vma_range()`
to report invalid ranges.

Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
---
Changes in v2:
- Drop the `warn_once!()` macro and its KUnit test.
- Use `debug_assert!()` and `pr_warn_once!()` in `Vma::zap_vma_range()` as suggested by Miguel.

Changes in v3:
- Add `#[cfg(CONFIG_DEBUG_VM)]` in 'pr_warn_once!()' as suggested by Nicolás.

Changes in v4: 
- Replaced `pr_warn_once!()` and `debug_assert!()` with `warn_on_once!()`
- Fixed the commit message to use VmaRef instead of Vma (as requested by Alice).

This patch depends on Fujita Tomonori's series "rust: bug: support WARN_ON_ONCE()", now in linux-next
Link: https://lore.kernel.org/all/20261208221032.3473486-1-tomo@flapping.org/

 rust/kernel/mm/virt.rs | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index 63eb730b0b05..0646ff1bb1f6 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -115,8 +115,7 @@ pub fn end(&self) -> usize {
     #[inline]
     pub fn zap_vma_range(&self, address: usize, size: usize) {
         let (end, did_overflow) = address.overflowing_add(size);
-        if did_overflow || address < self.start() || self.end() < end {
-            // TODO: call WARN_ONCE once Rust version of it is added
+        if crate::warn_on_once!(did_overflow || address < self.start() || self.end() < end) {
             return;
         }
 
-- 
2.56.1


