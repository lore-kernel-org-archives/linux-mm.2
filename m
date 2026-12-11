Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A0F8606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KsFoTRGl
Received: by kanga.kvack.org (Postfix)
	id 785C06B05B5; Fri, 11 Dec 2026 14:08:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 737C46B05B6; Fri, 11 Dec 2026 14:08:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 673B76B05CA; Fri, 11 Dec 2026 14:08:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 36D666B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:08:38 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B8AABA0BBB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:37 +0000 (UTC)
X-FDA: 85532638674.04.CE0426D
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by imf13.hostedemail.com (Postfix) with ESMTP id F1EFF2000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:35 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KsFoTRGl;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3MkocawUKCJcGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=3MkocawUKCJcGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016116;
	b=zKJ54lIfBU4GdofnwZwWwgOizfd1g0WTXvFHOWf/1uz/xXJENUd8Dpu3Jc7wFQiFfetywd
	9h3U9L53wk7vD0AVCYIFU8kmp2B+QTppGSu9dotN7xhjKZAlezHifWsGFoWVlil4pebFdp
	LymZKOI/b+VxPK1whp+T0hLp67lVZRg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=xTwxciXQZ29KDmO8j8zJVF+0pvE77A1fc+/E2fMIs/E=;
	b=ptRIllX+j2TVc3ZTnM3pu0pV9bw0uhStDsLOiTaoYcF0v2QThMfNpLlMPEYJsc5DY5Gsdt
	c1ekCZxvRQw4C1kdLSDLbVgbletQWGtTR0ovnekscrCFhWmeR4VpfC3Ongkx5N9lR1HS0H
	9UnfSxjdqKZNe2plx9gcGaKNQQWY5tU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KsFoTRGl;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3MkocawUKCJcGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=3MkocawUKCJcGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bb639459e8so1406168a12.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016114; x=1797620914; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xTwxciXQZ29KDmO8j8zJVF+0pvE77A1fc+/E2fMIs/E=;
        b=KsFoTRGl8/MEE2UURVn4f1nWIm9fBd7Cz3Y3Uzc8Qo9Z0OmGQTHBCC8SHGNuMf31e6
         EnJlmCbgc4hzGgjEbZC2Zb9KUpQxV4DRfE5uxVZI9cYls+qgmpbbZ5jCTEUBqlTCwukx
         CM6pbJy7JNKp5IfimMbLfRIhLshGgtf8DuKtIyVovgvbNBQMLrKcAlL0JDUjpi3p+qSJ
         KxMqz/+H7BA1+wD30mUwlsLrZwVf6uK/rr8yl5U8REO7E1N426FPGvHBSjzzAmFUAGzE
         m7nyyWDl9DgdwvLygv659OqBcN7Gk9SBNBvHvYwPcd0/5DY8DdisVzF+ggq9M2hdYFvy
         o9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016114; x=1797620914;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xTwxciXQZ29KDmO8j8zJVF+0pvE77A1fc+/E2fMIs/E=;
        b=bKkQMNC0WFeF7EP0qpU3me27xVeISFt3IquOYsDpH0buO0HIEf+mtSgWeox4UiEukf
         aA9fCas0ZmpeTPBiFDp95fw3DyjAXHJvAhkAFL2PPliDMsLzADiYuZW+vNOfyAQqSzkv
         GbmBsO4i7489W0crpr+riMAVwkg70ntZ//xF/PIesYgfx9YhNPZ45F4J7flpYbP1cRoH
         VaibR/019LvKANbdHoYKmtvVjo/gjcOKfvni+r2lzMfR8cgXAoIkmY4Sp4XIsA+4jx+g
         kjes0t2FjIcwPbVY3M06j+5YwAGA5RJUCc/Wt56Hq6vuibBu2kbA6qSacHZKqD9t3jxe
         TzsA==
X-Forwarded-Encrypted: i=1; AL+hErG5AwWyP3B0YjhwB18nh6HwYtSR24eLRtMHXTOH3rVJ+JM1xK4O6vlciat+am1j8EWnsJb+n2SA9A==@kvack.org
X-Gm-Message-State: AB4q+uG19pJzW0dOSHWzv8XmaANkx2lAAI7S8oobSqOVnTGqNpGnmiyM
	YxGO6LQ402R4h/wZjUMbuAFqVr4TPo9oKXkxpjT6DvNmcLgy/NwaH+8pweH7Pjbm8ogBHwHfC61
	D6g==
X-Received: from edbbe26.prod.google.com ([2002:a05:6402:1a3a:b0:6bc:5f82:9d38])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:2110:b0:6bc:b491:6e0f
 with SMTP id 4fb4d7f45d1cf-6c16dd1e4e5mr2580823a12.42.1797016114223; Fri, 11
 Dec 2026 11:08:34 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:18 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACJKHGsC/03OTW7DIBCG4atYrIvEjIEYX6XKgp9xixqDA45VK
 crdQ+q06fIb6X00V1apRKps7K6s0BZrzKkNeOuY/7Tpg3gMbTMUqAFB8C9bbeJ5WePMt0L2dMq
 eowGLyoOaNLGWLoWm+P3Dvh/3Xeh8afq6H1/42O20GJ50C18wBEdeIAYBatyA/X/rt/x76lFe0
 pJjzYlv8y5I2espHJyxCp6Cs5W4z/Mc17HTJIYBetCgTI/ByF6G1jhzII9GDNIpMtordrzd7i6 g8gguAQAA
X-Change-Id: 20261210-kasan-optim-vrealloc-291a25c15f6e
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
Subject: [PATCH 0/4] kasan: hw_tags: optimize vrealloc() grow path
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: b99pz4y8xp5ift1sgz8azsy5a47p9pw7
X-Rspamd-Queue-Id: F1EFF2000D
X-HE-Tag: 1797016115-261712
X-HE-Meta: U2FsdGVkX1/zQv0HyRCHeOS6GBA7gG4hxlMVnLeW15+tq+xy2omfu0PhmfXW31MiomnTP5CnQJt5xgEI5fFHUNX1JR3GgS3lG/C5XtU9XEno4ScMeBmUyR8gxZjJNN+8ZLIPLh4y+YD7Vx4jshRx1tQo2pOpGJ89NmwpymmiPl69tRExjpvxsm9rERGlt6v3NUIJWK9JGBg4KmjfKSK5kbrFkH5LzvuMsO8m0m9dVpwnCPwD8yV3q+zAfh/Q0E+tHy94JsHh+KzSDieMSp54cTfZgzw3xA689A/bv3UoMnzobZgvyx22+xPJahC9N07gvuxO1ehUIqJNtUozic+s+kjI42NFL1qnY+TxDZK5WCmKOzRzwWdH4b92FaBzhIcaf9bnYsTNesGNcK5uK11EviTWD3XwKWggvhZ2mrA0fTfKghyLV0aTgHNFn9mUxI54vwQobpDR4ikBRMAISWoZ5k/EwPu3u2JkXwSYND+kXVqrmR3I3QOIuw+5WKnu4RFWOmEsZea2ASfcZ1lmocHuOcbFKKrv4fLKuRdXHB/dSeLIePzBWZ1tkHkpOXfHnbmerleD/UQ/y3DhqZw8LXCL7YfEJXAh4wGliJ3C0afjaCdQNevkfKGfuIs+89dUerog4m7BaTvQVNgciyIDZiYF7v3gIgMzsceleuoLhli9Y9gSEeh/GNGAOuSKHgloO+KIN6K1Shs5u2OkwEz1WVuUk77233DIgB37fmALZBjon7KZuc2NhpSCW4HIjoiMmfKKirnqPp1quRUhvYBTbk/qvNK8W0dgQJ5rND0cCDNrXKpwkb7QGk61Ao+NXjAi7ZMt58kdqjbRC1PQD9F1W1/V3Id5N+scHJ178Rhtv2brjmBxglVhChOmCvHIDpfxys1cFrosYTsHIIUqGP7hhv25XUgB4VjEfFKDI3U74qjGea9HMSONcjj2qTVPPcEpQtwUP3UJM3lTEVrAlEJENH3
 NMZFZ2YG
 LjxGIeoTF0s7ZheqVVHJm1NiDQnDs7oyRNc3gbEP0lO0df58EZVd4T2yuhkEZH1kF2BsI+ZgsolUuGxtXvZ1JC4PkmN+s/pewpDtFHzSlJGfw78EmhntMWGZrDvX+WwA3Y1sx96vKowALczUgIqLaKpc2jzLcCc6yjdy06R1gNBcOk/ySR2PyNsfI0SXk5FODoQF7AMVkWhFlVY1UYYzrXf+TbPgD3SSbuRv4je0iMUOSDiUhFz8o2YDiBFSaqVuMYNixRGV4mzpCvjzFhpvvOk5hFrmSik/GDLCeicQTjQpAcMu/DmblPv2m842pdl6czrCfUk3DVdlcr6t3N9xcSJ/lcipFH2HBbjb9jcJJ3fYMFpRqa9qQHdsPtsdsOBfneYBtO9lo5vKrYLUNOepgs3kwb1gOTex3GHpUDf7I9mG/mrq9gRj4poflpfNRTIYEITCyfzgpD2sRtEne3lCHJsWWYEAnXmK/7JqK3nh3EHFFexkCLwp2mVfom8l+0+zNKI8jwfKzZ0EaL7/1VIy9qiwhkERv+AY1fIpjxCoaVQkimfj9/X511a6FFGF/mVVnvOT1jxQU60QP4Jnr5Hdnb43Z9tzi459qFsJXl1n2iIzZgt2Ax6gB4qGVpNPvuei2r0/ytxqUORafybqKyCTf8O8/kTQrehmWrGf75UyP85SaBNqwQy4vc2esChY+dZJU8TXZDbd12Tcs0IrSOt0QRd4ClFb3zg0wdqSDpeUkNemrKQmmDiT6iDVVR7XaG0/7kB3nSE1rvRFcFo/hWMV6xIHHJxyaOpA6sbCx87AUC1VlzmHqFTBwbhHtNGEEmJ1Ljy9I1mqM/THE3lnzJZd47qeavMtAeBxDGg9EUt/7wyuZxXFyB3lp2eB/01aLX+eb/m98A4scP54XAUP75V66l7mfl1he0MrCAkxpHwb0U46KC98=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on my recent fixes to vmalloc [1] and vrealloc [2])

This series removes unnecessary work currently performed by HW_TAGS
__kasan_vrealloc() for growing reallocation:

- patch 1 moves __kasan_vrealloc() from common.c to hw_tags.c & shadow.c
- patch 2 removes last granule unpoisoning, as HW_TAGS does not use that
- patch 3 calls kasan_unpoison() instead of __kasan_unpoison_vmalloc()
- patch 4 streamlines the hw_tags function for better maintainability

This also prepares __kasan_unpoison_vmalloc() for the next series, which
will be able to exploit the fact that all of its callers now pass ranges
that are page-aligned, as __kasan_vrealloc() was the only one not to.

[1]: https://lore.kernel.org/all/20261211-kasan-fix-unpoison-vmalloc-v1-0-e=
d7a0adbd1cd@google.com
[2]: https://lore.kernel.org/all/20261211-kasan-fix-vrealloc-v1-0-609635090=
743@google.com

---
Pierre-Cl=C3=A9ment Tosi (4):
      kasan: move __kasan_vrealloc() out of common.c
      kasan: hw_tags: skip partial unpoisoning in vrealloc()
      kasan: hw_tags: optimize vrealloc() unpoison
      kasan: hw_tags: flatten __kasan_vrealloc()

 mm/kasan/common.c  | 41 -----------------------------------------
 mm/kasan/hw_tags.c | 28 ++++++++++++++++++++++++++++
 mm/kasan/shadow.c  | 23 +++++++++++++++++++++++
 3 files changed, 51 insertions(+), 41 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261210-kasan-optim-vrealloc-291a25c15f6e
prerequisite-change-id: 20261208-kasan-fix-vrealloc-1dbec022d015:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d
prerequisite-change-id: 20261210-kasan-fix-unpoison-vmalloc-4436fd7b9a51:v1
prerequisite-patch-id: 82fec4ea623d82ebcf877c56270a2d5107b65508
prerequisite-patch-id: 06285ba09968d5a396a8fdbdd011b07c4b9e7d2d
prerequisite-patch-id: 86731ab96f62280cb6679499dcb9d1faf28ee7be
prerequisite-patch-id: 954ac20083eb325bf20db6781b808859321b95ef
prerequisite-patch-id: e262535378b888c696b738dc90125a805300c61f
prerequisite-patch-id: 8759d9b27c7f09d2b354ba73ec7dfba1eb91d4d3
prerequisite-patch-id: f095873f0c94dda30c3c6275d94ccae244194b4d

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


