Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6E40606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m7I3RfKM
Received: by kanga.kvack.org (Postfix)
	id 6A0776B05CA; Fri, 11 Dec 2026 14:08:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64C606B05CB; Fri, 11 Dec 2026 14:08:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53ADC6B05CC; Fri, 11 Dec 2026 14:08:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DA2BF6B05CA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:08:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6D3B680B60
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:40 +0000 (UTC)
X-FDA: 85532638800.03.7E6A7EF
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8C51840016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:38 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m7I3RfKM;
	spf=pass (imf07.hostedemail.com: domain of 3NEocawUKCJkIMHLB9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3NEocawUKCJkIMHLB9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016118;
	b=ObRSvbVdZJ08j4xL8coyBV2PI3QNhOjvuF+1CnD+4S8Li0e9R6sIqE8k4nQrh4AfjBJvv6
	8IqCQBdUFhw5eEqj8Ziwhu8MHW2OCmywtrJaE/uRsbPYiTiVZLmEtwlR7zbivFMDi6h8O6
	26wSG+6tT7sSHQfjB9vZ8eyDOeNeOLU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GHfD8I0idanqFIr1SJS/5GMcGPzR16vj3tSUASIYhgc=;
	b=qYrihLJzx6rkmGOpCsvXeaHOpQMv4jFEetFxbk4lx/WiipHcNomi91a907VfxbGka1BmO6
	M9rltJ88EDKvaGvN12vqwsdJHo9LFEwK/o2nTmEw77DWrx1/XpTlKb2J3bcTVxoe23ol2r
	axx+knOhDZHAA1z4Jrqd+5bADiJm6eI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m7I3RfKM;
	spf=pass (imf07.hostedemail.com: domain of 3NEocawUKCJkIMHLB9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3NEocawUKCJkIMHLB9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c526d54addaso94093366b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016117; x=1797620917; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GHfD8I0idanqFIr1SJS/5GMcGPzR16vj3tSUASIYhgc=;
        b=m7I3RfKM3gy/RVAhCyoYnTx2xJUQPAi9yfZTvyQIkSq7W3WpKi097hY5fWhXxJYqhX
         pgykhBEuOR6/ty1z2DY/TF2VKTUUFaBvkmrjzJmpDunqdEwAd8ckSNACiagCzAZ9wqx8
         Q1x3/V26B6yKdRozodSVCsd5K1qWwJvnbDq+76Y4Z22UYXkm4BJ0ld21tc6d12J1MPMo
         mifzE1fPBp6W+/dM0euIAmLRvI/U5kmBTNGc9GuFl3GttSQMsFFdVp9IDXObXLDfbZEd
         hp//E+kiVKnhXAkNxYnfwT1td248VH6Sp1OUoY7D8tHNx538GZQxh5XtKIymaO+kfcPf
         w8EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016117; x=1797620917;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHfD8I0idanqFIr1SJS/5GMcGPzR16vj3tSUASIYhgc=;
        b=hTE30Prk+JbZ1wQmoYhaIPCf2LoPL6jgtoeBI2ttnUv2rm+5//ODuAFllWHgUAr1vg
         70OXs+k/iR5Dih/odqt0oJz/iEz6+XpRLSiQANb87AK27+t7hU6xTIlo1L9RVfhXyDpC
         HgjrL4I8IAqxGUQ6l5ha+XmUNzOlgf3Ayite2LcDwKvmKdkVws1pbKS14HK1O5VyakkE
         ud3LMWNPGeenCoVGHnVfdZlVjmA0zVpaiercwFlGSpdA3wGpqweR8yKFkbaAqL+jDlUE
         4XS/6/Am1JV3KmrqknAsHFNw+23N75mtq52CJJvfSj7dFz10OqGNPtpjBJ3MiNUQwDGA
         G4ew==
X-Forwarded-Encrypted: i=1; AL+hErEN4ANB/TOcMGP7M022y2C6t2eQu2V2bad9uZkF5j4sc1pa3XMfvwjkaESf1wLtoy+k4Jv9Z6Tszg==@kvack.org
X-Gm-Message-State: AB4q+uFlKdRIhcN7Gy6HyTaBiB1dA2KcvzAEGh+KpBTUZsPp0MbfBASa
	YG8O1ygmqgC6857kJSGGdeciwLzM/KGmVrz2lmo/f+gsz3N3vgCdd97hGPDUmR0c267+HgTfz2W
	Cvw==
X-Received: from ejrd19.prod.google.com ([2002:a17:906:7f13:b0:c55:8b42:51f2])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:8e17:b0:c55:c3e1:1ece
 with SMTP id a640c23a62f3a-c55d10ee40cmr267132866b.20.1797016116997; Fri, 11
 Dec 2026 11:08:36 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:20 +0100
In-Reply-To: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-optim-vrealloc-v1-2-68e5ef371b1c@google.com>
Subject: [PATCH 2/4] kasan: hw_tags: skip partial unpoisoning in vrealloc()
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
X-Rspam-User:
X-Rspamd-Queue-Id: 8C51840016
X-Rspamd-Server: rspam03
X-Stat-Signature: ebyx6o9qjpzcefe97xguy9p35oyheh53
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797016118-830175
X-HE-Meta: U2FsdGVkX1+EZq06Y/5zGWaTl1ylkbTkyNHbeRzbkUfXtrGWMNII338Fh3No5l3IhTKEIEsW2tHEcvmaKZRMZkP3oYX6gqRmXWRC2xjxu8AAH/avDZcJCduIHsF9U1dBH8L/o7fjBTGCrcPE2SSzRqHdVJDb/CfQG+r8fNI+U1GYrFRsyzAl4yOjSdhUQv/vaTMm8kTNUAQ9FZS1X0OI/EcPguJZxEVBDri89AzM1y8TyoaPzw9WhKWsxvZpDLy6H1WWwHTSPhZ6ZX9td7QCWOmQ7Rp9kQNS05aRVDIs35oL6Ip6oCAeCXv/7Wk4Jbu1PeKr7wvWKN3tKiKePMbHEmxr3JZs8D9QFmAHNLCyU/iX2yO/KEEdZF+0UHBBEhj/+HJQR7IF6Jv/TL/M13ANOBgTZpA8b2E2VfdKclFJQmX//Gm30KCXYOZgzr/uFqSKA+t8usKTAPoSWs/Kq5X81JcXe/qNcu3iqD+8DIv17F+QOHw449lNQ10hCB3zxUXREXwTloQYTZilIflEazgR86Cu2HT1ei/M6XeGySlvLgr4xJ+gNgfAuVxQ88Wu6Xu/q+zUp6AC8j4ITvh6qlfpSMKrE7J1Sjc35UyLrQVihiq1jfKkaT/Oo9eyZGNTEfn5IyCFGuilst6tRKVi8Kw5naY+TVxOCsFP1fYkWNoa9FLotmUghjwbmzK0RHWGJ0ACCe6h5UF18eXKBmE9Oc7oHNUYlWpkTzYvdl5A852qtXDfiZNpFRbgYsevSNmohYK/NshvhbFn1JnUJLLExsQTTbPb2LYkXfRlLDpNPSRiAwMxoPBwFq56pNat0t3dBfGw/MYfnd3tSrNQiT/7MNapPektNoZ/6nrHYFwIygjGQFG8Dv2+VV32W8R5fJsZ6pRYzkC+ESCPhOEN1TLICCG8ZNTa45Hzj/7ireG08V0E314WAHAOfK6S53ghaO+HcXBNXRvWheLleF2hx/lLJv3
 6EBi5ssh
 o3v/hJwJm1U0FBElEk3CiEC2F/jc0BZd+hc1eXMLST4bHfAAbTQBorrMnTM8Y2XLWA9ify+8d/JiFKPp8ii6Q5Q5Ow6XeAaAn8XLSUU2jDUhrwTt27dP0IqFPio5RF5f4U1LNy7pPX+HnX7KuAdRE+mQOtU0QD25AFOJoK+hcezNp7ZbVL7ySraIOBMsLVF0NmKesAUgJ9xT3nlWIymsQJJ/VABM8dRrFIqazeUvo/PS5+8Fo4XiTJr+0wcHiighZvzLN+9r2QIAP83JUkNhefO3iD1qPzA98KQ7b8+UBEa11ykL73g6xgpG6waKRp4LtbEVyZ8HauLetrd+1YdlQvdoa8K6hAut6vkVGNEmBViixai0Qk8egID9qUB34kgjbz3P/s13cBy7iYZZpP0r97cLmvRAk0nWGYKu4LZ2U8gEYPk2476b1sXStRqWsGFOD4Ry4F8hcIeuPVzE4MgoqSi9NQq1aLCYYvCXq2iLGSywMtScvTY9p6kMQ602RLxZGUlhkh4LesRPv/F6tq99zLSd7sm6taxG8y4fvYxlxwjwN7AQoK4tY8vZArQ6omECpcsDygmURvrSBud2A0Iw3eA8FE+cupk8LZCxYRrP1PLJMdk3LZOGmEsKge9dyDvVxtJVZlb8xr3I3KBlucnBHSs2HyH93I94EmKX7RSXYQnR8+79qjoBp5O4y2izlLb9UCruusGPKyMvoZF1g2quwihJMKPzBQTBLbzK2smM0APZRtKdwSLDYEbl2YSyQy9CZ0cfudRJgVHpOgffOjf1SeXru9aiS9XRaYQRcf1q9XUFxhYcQhqoYReBsR3QWfDdpwU7gG7qo5gy5lVnj7qrrAzjRmeyyrizEMtcfn5AQIoyjN/1pHDE/A0bj7vp93QX1xvAQlw6grxhEmL0EDNM/OYwm9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The use of round_down() when the function was still in common.c was to
also cover last granule unpoisoning. However, HW_TAGS doesn't use
partial-granule shadow bytes and tags whole granules. Therefore,
unpoisoning the already-unpoisoned last granule of the old allocation is
wasteful.

Fix it by unpoisoning from the first granule past the old allocation.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4cff897ec10d..44df8ca4f624 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -394,7 +394,9 @@ void __kasan_vrealloc(const void *addr, const struct vm=
_struct *vm,
 				     poison_end - poison_start,
 				     KASAN_TAG_INVALID, false);
 	} else if (new_size > old_size) {
-		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
+		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
+		if (new_size <=3D old_size)
+			return;
 		__kasan_unpoison_vmalloc(addr + old_size,
 					 new_size - old_size,
 					 KASAN_VMALLOC_PROT_NORMAL |

--=20
2.56.1.987.g2ec0ab4260-goog


