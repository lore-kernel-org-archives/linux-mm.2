Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7147C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=do4JJmMt
Received: by kanga.kvack.org (Postfix)
	id D981E6B05CE; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D49EB6B0609; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE9CF6B0640; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9169D6B05CE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:18 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 03CE2120F6D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:17 +0000 (UTC)
X-FDA: 85496009676.28.5E5234C
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3602880010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:16 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=do4JJmMt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143996;
	b=FwNVVjkDieRTCsPNkqv1p7zwTQroAtcZVvZwGndabBAqwrS/qX/rrITgHfacvV1bPEFeQ3
	O9U4wcK25WpEvEGx0hZHMGshEGXrI7CEedds4W/zAUchOA/WluFK6AhWfi+Xlsc1YH4ZpP
	3wNqqp5UVERXDSpm96D3M4G8lnLEa7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nPnnLFXSw44DGuYUD2j9k5CN0JFxjc0trYhewBC+GnY=;
	b=6S++zoUNMhiocXR0p3CepI6PmM3eA4zFLKf/UhXH8e6y7/KqmGLT2GaMehVS9zG/VrnFtK
	QFZb43ft9uRnawKt1sH81ox5RlqlPuPNEapE4E3Cijhem0iiBayTdBJgxmnFMef3Yl8zXX
	zr3MdgVqb6Tu3ZjjjqFQnup1UJO24sg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=do4JJmMt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1657517a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143995; x=1796748795; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nPnnLFXSw44DGuYUD2j9k5CN0JFxjc0trYhewBC+GnY=;
        b=do4JJmMtMuH2ih2XVoqphmROY2FBPRMtgNu/T/xB9iDUCXAj2PouvuZM6QDFcCIUOj
         +Qu76NfT8kkskHmGMj7yZGlK4JEjS2sgJZ5pdqzalxyplT5Q9hVQH32ht8ygX2UPO3X+
         l+YBnFQkwkI/coPeuexU9Ur2Npy8wors/oEO0EHHeTubo+JacCeNlZ7JsZZ2WliGeChn
         +adzXTgHkGvmxSOvx+QcGOnXB8NVej4VYZnBzxpuqgu2gk7b8l4x/kHqo0pkr0b4qUlB
         ePwFJllPQYgE2LuSOv+YI55av6gqL9uOwxd4chagXV3aiYzE2kTdv14laD5t268y8jTR
         9XBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143995; x=1796748795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nPnnLFXSw44DGuYUD2j9k5CN0JFxjc0trYhewBC+GnY=;
        b=a+YvenOnsn8lPmD5LCfkIZNmZI2wV9SBNTRuWTVW98icb/xOnxx1LMi5VIAEKUXTLA
         WIIOs6e1foXO2Oer++Y6YeC5o6CKkj/c2KwQtbKngOR/AXQyhfgzKciHojHM1y8XKQ3o
         DeCx+U0/l31Y705rwLIkf9Fe+BhggyX7dW99GlwIYp9Hta+EGvhh/WAXqxrYaGNjoSsB
         /CMRUm3y4gWlgOzqTzCACj4dAATtdw6Hm/J4Nj4PlsJ3O8BPHrEmE//D5Wg6HwBilTW9
         PANdVO9kKMCSPXr2bdDoGPlgA+MRNRIwfUlMqX/TmAE/R6TgHOi+pg9TgJ9+GkfzRuJA
         rbEw==
X-Forwarded-Encrypted: i=1; AL+hErHY7oJM3IMSR2Fg7qnswZ+UIeCPSVN4Oq6Lhd1IVKrdwOO7+XXKmsNJo+RDCJNu7OLu59RbkKbS/g==@kvack.org
X-Gm-Message-State: APuU4Z/7XjrIKarr/34J9p+JXbgRiDYnvnh7YeE4BBYvVOuzXR/ebhyO
	tJ5EFCLxRExeb06mySp25gDJEAeYH22XfZy3awdMlauUquowtezZLE61
X-Gm-Gg: AZFdTZetK3c88O5QU/UXcERpoo0J7y23m1DxP9iqBW+tNN1Tv0E7qzmCVRvHMffmPpE
	N3sxbP49y4+5F1Iv6lR+eVGfV7RK/9BaEIz8u5PlwSQQ4aXCTWZDero27MXuWjAgTADXqbUTiub
	Vu4Ax6JVpplpdMMrI64nmccMWi5H+1ph6TuZ6IqEz/lb157JcsWTPmQmAruPJMfIHMn6wYbANac
	fwoAlNd7aOEuf2TU2viMAKn23WqZjkc8EV4cDRDvDK38HN04ZD8lJbtT+kWBEOF4gBIL5d6Yfsm
	d0JOnj6rUuimEm8oNKL5QMiQ3trL/qOZXxFUT2hn1fboU+PfSMumX6L1EtwerleFuswlUfDTZ0l
	/qSNS34cZ2JtGniaPprd1FAzs3aOYesX1tEz8RMrI1pb4wPfzVksp0BIf/Mgek0gv6pQDv6PW8K
	OKbomsR9pH2+514cO79aUkT0/lBLLZJEpVrsJl4kS/xC9cTkQcviOKtjLaDRWLMCaQ3babNZVES
	TuHMYIEB9UM53igtNWh34DnTtt152kejMKhLs0OqAvESCOy1vEaNA9JuNktAbCV2Kz+7VwVVUS4
	i6PkYD1sFDXudkCOHgHZb1AREkmAvzLgQqwwQ4BQXHgyiy3/zJBJ
X-Received: by 2002:a17:90b:2f8c:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b41c95aec8mr35776365a91.46.1796143994926;
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 1/3] mm/slub: remove always-true check in calculate_sizes()
Date: Wed,  2 Dec 2026 01:52:49 +0900
Message-ID: <20261201165256.1286791-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: g4mwbqojg81zt53mz34p9g11iaoai6ax
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 3602880010
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796143996-646497
X-HE-Meta: U2FsdGVkX1/OLDb4PZvuiMWO4HW3X23xBgO1w721CH6aPVPxmhFQj9d20ic1By4EK4IVzu78N6aXuof41m8OVKM0Nt2dKBKbSO8t+d3mqSST/UCvKu8GrdSCwOtwagTs/NalnhsWNRZN2Xrzqr9yB/+PrQ5gNRnP3hsYitHhPJCsoEJcxcVpHAoEJBRtu+7hSeLCy1v/h1WwQHsR2zhLbWTXwRgpCC9TU1je/l4gMlV4+HMX1y5jmw1hhttn6isoVt3WyAoHUu0ZOpn3TdZUBHaP0ztrELaJqTrjAGzdRSCoDUcCLv6SgVNn6oMM+jpIVQTjCKy/AUk+4Nfw75VfwJuHYnQy2Y2J3ywnl9PS1iBUmhecPKJr62y0xGTu2Y053HW4rgPS0vSbl7/OlF1cRwwC4VVnqQaCsGM19gWuFxAKheHmhgmQCZUIRfBs/yFyD2hl0LbM3GCbKGP8msGSX2iTmFpP7wtE117hHIDGj2x90wrGI8D1psBhbfrILMyzhbNxi8w9e848eGHquF0FxdSGjpyRJ3gtVNoKgzpphqGqyh+h/OMZzwi5gfCIHS0w3ND9Oxi4V34LhvC+8xgeAAgjCQ1u/P/6JHRDGuno4rtBgjFTmC/AhKoH2KdEYsGOuXdH3mofoV5GQL+OOH6XUazvSk51UMyMbwr4BrF10vGRy+AEvaiH6TmsGp1WfF+emqgifX+oIZmLmDscFEjAuPpGJytVyZrmStndG2IdFHwTPI6WyEA/IqoFQm/MKV86ez7/7ltHtU84j8bdB+WxSt1bdQg9p30zvYBy/36+rhXbPtzTPrhLj7sqa7D9NkRNb040jbuL6qYmTgf+03CtSGbG3J85NKTyLZSyMe/82GWDlDB7o83kgwCyAaZuMfUTv228F6+Ke05tNbPxV+EMSDU9fzBFliuN73ZbcRKvmeBUYit916g3OvYCpWCquyFawMqSDXTO7PW8NvrqlkC
 eu8bQ+tV
 tQh1LBFRGhvJRhjhK3OGlKpQo1kVNqCOxzxoISNc5Fpz0orgL8Jx6F1y522wFpL0bRhxofYa5llGLMAaG/c+pAWLgHlTBZZH2dwKj9Z8OL1aP79z8fzC/DXk1dQ9ZiHmGrC1E3M4thXTh5Qcp724zen2RjR3sA/A/nxUqZrUKnpN+FAGymE+u+0LyF9+N7zGYxqCCdxWveMj0XCQbmWrFmdx69dLHqVq4ecSiIwq10iKRLfmcHrNg5R1fBy2jKjk81SnsxkfngYyH9K6d2vCnwU/l9EkgAYhf+3pC7hHNyadHK//CbAm1Y/ZJO5PnCN4c46vpffxhUr+MutUMTmMf3bh0TYJ/sGkwvrm/WEk1fbuFIn6nneRr1xF41dc153Lc90l3I3O1U62dHFt7TdYaWqbc/0nsXz3pi/Y0BootpwlDaqUr76e2ngfytP050HYX0qsgUweuJ0ICJwffw4D0O/eMSeYpIDpglOlFObuJzwEmQZOLyBgQNkHVxDzFWGxWl88XBpFL/FQy9hd/er4v3PcNd6WMHbDbniQcmLOqh1s6mWeWX8drv0L+5YgMdlQmNf/mb/ZeIZ93eQIuofTER/glcqDQKmzXS4AgVBJnTqn2RNGVYK6n0nUX3+J0dAMIU1LWgE/ddZYA9PUFmmpegd4HsD6rh6sTlFniOv7N9obRXLs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When calculate_order() succeeds, a slab of the returned order holds at
least one and at most MAX_OBJS_PER_PAGE objects, so oo_objects(s->oo)
is never zero.

So remove the check and return 1 explicitly.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 47a664427c50..e966a0de1515 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8233,7 +8233,7 @@ static int calculate_sizes(struct kmem_cache_args *args, struct kmem_cache *s)
 	s->oo = oo_make(order, size);
 	s->min = oo_make(get_order(size), size);
 
-	return !!oo_objects(s->oo);
+	return 1;
 }
 
 static void list_slab_objects(struct kmem_cache *s, struct slab *slab)
-- 
2.53.0


