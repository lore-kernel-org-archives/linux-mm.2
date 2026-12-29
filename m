Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9D94606A687
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MovP4kNM
Received: by kanga.kvack.org (Postfix)
	id 0D3976B00EF; Tue, 29 Dec 2026 10:05:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 055A16B05B0; Tue, 29 Dec 2026 10:05:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5FEB6B05B2; Tue, 29 Dec 2026 10:05:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BBC1E6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:05:22 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5EFAD80990
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:05:21 +0000 (UTC)
X-FDA: 85597344042.03.F64AF8F
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5D49CA0004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:05:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MovP4kNM;
	spf=pass (imf25.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798556719;
	b=ecw/dssW47voIfNLpIMWu7F0DoJZET8BkhNeXJcLnqbrH+cJgcUopyEgF4ZiyFCH9R+Ys4
	63c6C8YOatOfuM+4VIVruC2egUOM+iyU3npIr6NNM88VYOatwjoRI+5uFJeoTF8w80Lrsy
	F/eC/5BPg55nww2jVxi33eZTzNkd3bY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798556719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
	b=tV7on8ktY49RkkNV8wRIEbfSIazkB/PJlwCP7Bw0HsAearP+QTQ5nQ66V6oSgVwln57AR6
	z/3/n1Xcqf/zNTe6F0O8J/6VyLutFB64NjB7atfHzznKBfNramsBlwjMhLCp7txYP82Y/H
	FMxkZOZ7dxC8n8ziM9HfEzGxqJtzam4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MovP4kNM;
	spf=pass (imf25.hostedemail.com: domain of kazuruuni@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so58917195e9.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556718; x=1799161518; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=MovP4kNMSx9Gapcii0tdlWkqd9Ph8591MYoJBWT1dJq6r6fUcoX7NFiHd2DAU0tW7J
         q3y+gcvcXST5ND5WVgwWBN6bDfkNcJFH796YZh2ki0NEww88pHT2e7SB8yuYYcmOT5WA
         yPUgUaRYjK0r5lDFhCeHw+Nzc94qn2AvC1NxMUFi/SMrgSP/TSmlypYOKtfbijLpfU+v
         RTUty7rLFuLMVv9/v9Ubtoa8tjdX9wq2JA7Nug0PdcBeFu5eg7kF0AhV11cLnc2wZIFb
         zR1u86Xbu9xj3X6L8sQaA3ZVhydaRcz+DuK8fTUcYPbrCsrJg7gjLbNYi8WGhdKlvvb8
         IORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556718; x=1799161518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=x0mTAXXv/w9y+cnf8YlzTqXf4uLmuQe+nHtQNHQON9QvglKTBq1X/nlXSRJVqYVDCF
         i6UFjLYHLhzxugaDnc5Rh8MZ2Hhz03ys3iJj1gPrMafaD9eJCLZ7XHZa7PAvdoqgnwe3
         qVGkwbRSPlGtUcAgRy04/YsodoQGMg4r+Bb1g4Ij6aPfw1pQHtQXXrH9dvQCcK+6hWYR
         ysCjcedwLAukgvZQyA35vqgXDYoLAG34KnlWfqCJ5LTev9IP1VM7a/jqWrixVjeLzSbo
         kdudoJw4y/HbxDz3OoKYOweIx7Hsnz3xqtpbfGR8Eliq6/P+n2UhO6CS8r56q7Jwq88J
         ws/g==
X-Forwarded-Encrypted: i=1; AL+hErGmfTlflNZ0gbnDkkasVuslVhVxUAs+wKMglHuzAsThl2eocLpJsKSesFx5a+bgKz72yPS4WsJq6Q==@kvack.org
X-Gm-Message-State: AB4q+uGQ3lACC5DQs/xon+w695HyVY1z/tXYAOfN5QLLPQG0aQCH3lA2
	J5YCwYRK0Ly4w1RQnl1yXy7YneVjBHCJv7vAaWm8rCpwipxevm/FUvDH
X-Gm-Gg: AZFdTZeLsA9ISAFfbWahM4a26LNRr9gDDkWsoYmq8Rkam1uYTVjHf6Cpq5/seQZmaMU
	KdvX8LObSe97+gNZVUVXTpSxhcw4UJmtaSy+qz92qF0JWqVOBYypYVpnsuFEMoS0D7CAhsMetXV
	z3GqIESxxb+Eo2hLyNWyRWQhS767mgwCmhEjyuvmmzVu3BmsMh0kmRLDEPcIFZ3snVpPA0KuFNc
	87y/3u/xQTa1kGlYDyp8r4oeY03pG93JIJF/zjtQDJxpTsv02C4z/7Tb1FvWMD8K/LLpNM3Vz0Z
	Z96vbbOPXjaBuABIvdXEcW+KAruImthujFq0LTojURvcEtqUAoCHdKdtaTe8CDHDhWMVw07pRO1
	2asoyA8lLHLpRAxVVxAMfKLI15Ns9Y1l828Gj59tMbiFBPbj9nSMC6F+atvd0eAbYSitAZAtJA/
	PgWuXQAC2VnFBnYNIXaN6rCDgcvgTdttufJ/JzlxdMd26v4PvOT2JdTS6e6VFNyt/aSEJbyKk6+
	+Z+qWvX8TdP6pgCqBEkefLUvmn+PeBrsEZihlJOPnyLqulMK1EuRkNtceczdyv81xbCI6VOVq/O
	hYxdi6/rbUPsHavr4lLpz2dWYAiNTeWkcfpdIZf9piQ5xhE5YCiv0UfZD3rvrnkpiopZUW4qum8
	LiH63QIy1SRqgkWa3dTpQKZALzKr7l05H6aLrNhVBpLXCfvXWlJ4tJgMb8kkE9JMEMnp2rzt1vg
	==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr403181775e9.8.1798556717541;
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 0/2] kho: compatible string and warning for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:03 +0200
Message-ID: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5D49CA0004
X-Rspam-User:
X-Stat-Signature: izb3qom7hohzu5wbuzzqymn88a3rzxif
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798556719-845125
X-HE-Meta: U2FsdGVkX18W94bnAqbkClCVuu9ZK3YsXODdkJ5rbeSAewiwda/9sX08RTmrJfq5njGz17eWsBriz8NRLcWy2gSf0VLYFVu+XYwaXkTPhKLkZmi7wnt83rlcVK+WRXG7XS8JScKavJryTLwxIwb4JBE/nXnLmDMRAx80qjiRUaSRNnFsDyR+IG5IINRFsltHjjX2TSggvKCaKoQR//1+PuVeAe1WUsTJzLfbSUj/Bnr0gsLMGe+SeJaj3rsx26Wgd6UH7iAhN74vimi5wMaBDHujaZ8LoRT+gL9sHVqigd++a7RA5GFcgXqkKXjzEV0zCz8cHyXqxnb/+BkD2mOXiqGuAbdYS+1myzvtq9Xjj0s4icPEnw5ug3jU7D5PqBLnCwLktK350bDF6SEz9T3Bk7gerbLgSX0FUKOaar178mnpxVDPsABJAbsE7+TMINTlrhWXTQvs3ZBoHiHncvtzOZ7KgmkTz3vagR0yZn/6KeM8IzpbuYYm+ir3L53TkZzebkhzu/F/pXKAUXF7jC7yzVaiXzQXthxwQ6V6sBwt0xHFDPIC2xQxByEU2W42VcPBJ5tgivvfxNzUtvzi7qNRJ75jZAwv/s6TLj9w3cs11G1qkwoXA1UAUSU/qnVNOMTm7ZTrhpsqRVcZ6ifPlJaWT0xa4xtQuldzSAxtj3WA+mK4EDl0T9pgXO1NoX1OXboyOCuPQvTXcIvp+Gqmd/jYtfk6AmBKJDoCXczgBbOFfhKrGph2eAmietHVOawQYLcFNheSiuxkn490Fch5+jHkftPYwGzI/u8KYZ8+jBIO3xLK5EwLD7MVMAQEEBbP/iKVXTOFRZqsG8k++j/Ft98P+VOm7p0zE9+9aDxUrw3l09/SDvJVgGs2etAyIoFHco8y+PNJG8Lb7/7BozMJYqhf39s76iiI3i9eqJgF3xoMxhh5+3ht2N0KVEat/fq3wuvjUJPVOsRL3V+R+ch7dSB
 cLDRPCpv
 yx7JIqX+0tgGMdOEJkVAaYT7LSuQeLEJthLK3hVLiU/U5v36iVRQUYIoVSP5nYC66RMnrFiFESh/09hXC9DK9kXiqyXjH64Jdtja31UaWHq5QFWt4IjaSHIuC3uLm65PMoI6fRxq3x1xYD9wpmMYuSzJVGUn9Mntu4thmeYGGyYm/VvHbYCAu89A5yl8NWGWZsZjpemtlUQNzLwAhH5YWF6hbI6kjgr27moWNLfNOHdigC97/OXBtiKUiH3XziV68F6FRqdfXCTxVyAxkoEfL4sxU7J1JAtZO0WiL4FGnjXZdUwP43qJRX8YHV2vtfAAG4iLtQ96K7Ea+KR9hNwAZmkRSMSh0RrZbV4+yuHErYPdLTzwbJg0O3mF0PkoBuHfgZ84jB+lhzwiR5dTMdXU1Rd91NhxAfGDEW/O6xAYlC8u/oSXr991AtXQhAouAnTfH3qCMoNKDn4Y1o8sOzae7jkkI97VqzweronCINr9gG3gXXS3xheiqOGF4qvlxiMyx+Yk4RaBdHhN5n8IzsFkcVWeYAQaWpOgzuSJp9hqP+txU5eD6rumdCngdsnvAaSwbpQFGmNCSFpcFyfrXhNhGB4DrLnjShXsXDl09qK5YSl6BCbJXpEF0BmB0R5V/MSEqQ5ZoXvupDcalseFes0vYrWziTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v1 restored the old property name. Mike pointed out that the rename
should have changed the compatible string, so v2 does that and keeps
the new name.

Patch 1 changes KHO_FDT_COMPATIBLE to "kho-v5".
Patch 2 prints a warning when linux,kho-fdt is present without
linux,kho-bootmem. On arm64 that case returns before the compatible
string is checked.

v7.4 was released with "kho-v4". With patch 1, a live update between
v7.4 and a patched kernel is refused in both directions, although the
two use the same property name. The same is true on x86 between v7.3
and a patched kernel, which works today.

Tested on v7.4 with the liveupdate selftest luo_kexec_simple, on QEMU
arm64 (virt, TCG) and x86_64 (KVM), three runs each:

  arm64   v7.4 + v2 -> v7.4 + v2   state retrieved
  arm64   v7.3.8    -> v7.4 + v2   not retrieved, new warning
  arm64   v7.4 + v2 -> v7.3.8      not retrieved, no message
  arm64   v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  arm64   v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"
  x86_64  v7.4 + v2 -> v7.4 + v2   state retrieved
  x86_64  v7.3.9    -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.3.9      refused, "incompatible with 'kho-v4'"
  x86_64  v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"

Both patches also apply to mainline ec4bfec84a86 and build there without
warnings. Patched mainline to itself, and v7.4 to patched mainline, give
the same results on both architectures, as does v7.3.8 to patched
mainline on arm64. Not tested on real hardware or riscv.

v7.3 itself is unchanged, so an update from a patched kernel back to
v7.3 on arm64 still loses the state without a message.

v1: https://lore.kernel.org/all/20261216102159.1434-1-kazuruuni@gmail.com/

Seke Kazuru (2):
  kho: bump the compatible string for the bootmem rename
  of/fdt: warn when KHO data comes without its boot memory range

 include/linux/kho/abi/kexec_handover.h | 6 +++---
 drivers/of/fdt.c                       | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

