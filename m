Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEFA1606A6A2
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a4wrbhP6
Received: by kanga.kvack.org (Postfix)
	id 5860F6B05B4; Sun, 20 Dec 2026 12:27:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5387B6B05B5; Sun, 20 Dec 2026 12:27:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FEEF6B05B6; Sun, 20 Dec 2026 12:27:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1E7DA6B05B4
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:27:30 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 76E381A0D3C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:29 +0000 (UTC)
X-FDA: 85565043018.07.F7CD8C2
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf19.hostedemail.com (Postfix) with ESMTP id 93A421A0012
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=a4wrbhP6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787647;
	b=HIFCQxfIha+iKIPJbo48F8rtBSNuLK7pT3WMD7WeeogUM3o+kE1XveaxymYeTYhgDfvNc9
	9PJEwKUitthbzoEZQGEU2TEIM1VoxuDSvOAZXY8luVvMoxUouX13uEsxP3TWlkdKNFAhC9
	PaRcXKEuhT/3ZxqX15eMIOVGF8LRCfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=NmaLBUUk0FT5Ix/Ze06ynUZif6OQURDYdJ+Voa9TlcdbYMC6qiFLrkmRjDpNQghoR+ph3F
	fkyjRzi1FSA4xp3dHhef2o/E/0q02CiAS3jNRbaWXwg32A4NZaR9U/gz7D/sA9nkLVqPkY
	cy7PVlZ/288CY2Pt3AorhgRwfGkmLE0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=a4wrbhP6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1545835f8f.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=a4wrbhP6NpyC0LEyIFipV2CZTEun+9+nTAml0WnQ2QkB0vd5B8jDh/DYm7AY9OrbiQ
         zA2blg2mQITr12wDcZCHsCn0TmPW1+bHa/GwgIqJXFl/azGlxPiZEfCphKT0EwsZQNqK
         V3uNa5gxSxR/gsOTxx06tJ57IsOMI6LapW++U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=2l27ZFCUclDR68GjiJNASW4WIxjz6rg2Cx07GPJ+4x/ZAtwI3xS3TUuxPosbNVKvrz
         XEQUppT9aKzIfiqITpLt59YYj36HHV00seY2+JqZnKLNeRtKhPEcJ1dAwx62Tu/pIXiN
         XXqd3lvUFVG4/swzyyEOGHcTEk5Z75rLagC0KuTRBmKeiZLplyThua712kM5LNzYASHB
         TpoM+NC1pM7sNTg/3h+u9BVtUuEbG9nbxqzoh7OLOGbIzlcMVLbn2YHNS0pjz2deqQDy
         T5EzXNmCWwSPZlMEfIO+T2fudGO/Cv+o4O8Y2jbZLXBVfNBOkYlf/xRgg8mHQeyi5iWx
         xd8Q==
X-Forwarded-Encrypted: i=1; AL+hErHiPqeibhpIw+SJ/S/7WUuWPbMZ3hlGFtZvAA/YLqSA43zy1Ncm1iphtdW8H6Nab8shYb7e1MLNSA==@kvack.org
X-Gm-Message-State: AB4q+uHjY8tILElEhFmudK0ZBq0rpUb7ZnWJvmO2MK0kmb+kKNqtTNSy
	UdoBGYJV3pmkSfrDa+MNu7Q26Z8TUBgTkWPBnXU9Pwg28lawKrlByUzQZtSZFtGfTIc=
X-Gm-Gg: AZFdTZck5tjQUBCJA7Y2pFsZwC6m4+jIm2pKF9w8cRKB8nmnPE5fzfT9dkEn1gvRKcT
	6Glcd9Z3hIjgBYMkOqOQwQmKnvfN3zXyl431RwKsnWrnlROWHEXQPRnCvAF0cjO1+RsW1rqEOXZ
	SBmclLL685sWWnR16JpwqnAMNmCq6jA+DMd8vjAtlPHHwffoE1zd1505N5Q7sDEXzQU/4ee3tRc
	HYlnLmHA31POpsIT3IzoVi0oU2b49enu8wAfxnXw10q/1RkAMyWpF896GPbTiGlDCIQGC6nRpz6
	MeYdjQk9OZLBdqkKA/ias/P1fz8s7sBb/1SSK0i9Jf2Sgkh9IVHNhKi6N03i8+sG8x1YdIN51az
	baiVMHx2CJSeZDTkv0xOt4hhX9Zsbs3e7ETbaCIUBHIwWWdSDSKCxdpmloD4XYqh6nvV6fZHUS+
	i2wRnazGQ103ztp9gEOT8HpzpCh33aShCtKjHy43+U7IIGUg18YUJ00zpPZ59aWPGvtapfMMr+h
	l4UFSMqT4XQylKksj/ot5jRYkafB4m3DSLgNr1TwubCZYq0upaPlnbhIi3f5HwMygZdKZY2CWmF
	XaGa1jY+WKmTsgoVbxO1spyX7xUJz/JcLrRrXfA2np8dR6WRrTMrhSPn5j8699rGd0wN2xaMu/S
	+N0EcqITcOw2iaHWwWv7ftDzCOCwgYoSfBDfG98c5USxGueMKldKbXZvHJOqp+U+2DUo7zFL0jL
	+gCIOA3BhQQjbkqQNO0GTXKLmAFrUEtTTQaYpar6yM7ewUqAM2TcPAKwjBjzBbpmQH/96z+DA7r
	BvMyXXLUNsO4PkKFLNAbgeaz7QT4KgXkUrOp2s1tgA=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: nfkooe3eo9bzb8bys814sfp4z9ucd866
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 93A421A0012
X-HE-Tag: 1797787647-215945
X-HE-Meta: U2FsdGVkX1+UbHdVws803uSjwvK4Jhn//VKmsgWBDN4Y21+THvedPzXI9tZDyr+HAaQEh7PyGwY30+h5NIS5mLNGO7Qfkfha/u10OJaXNsi/JnZpgwihVuT5qjW+5qGr3cScbQ7s2vRGi/HPBsDot7cYule20XLbkS8sNqzThYHb+qQlH+6oc4dirsr0FSapo6ebTowl/VcS1JVeB2dNfAaDA/9R2TOS4PpHB4yWtK4fP/oKV+xK2i4fHdL9KmtrWPt5JEw2BO9k0iydyLZGWGqr7BlLVLOVPfP9N5K2DpjvfEoohPjKULe8YIYG2aOzBY3MMBXWkwmoh+/4sL1vWbHREwpUQakL3UYhaLmI8fEYpI1+DJ3olV6cEBOY95UETz6ESUsJoaly92nOvPqW+HzY4q9YVDZiyARCnDkeMJugWYsIIBbgPD47j0LgFat8OF6uNG1UhITEP6WOduJ5TW23oJ4hANvJe242jXusgg64041R/3I9e2xSs2hNGXFjp2v+xIBnGL7CawigDbQ6izunpROzfdCJ9Z2WPZeNxqrVx7CqJbodYwE0PEhr5ovCrUVVzEJq579lzpewDvS5v30xvwMVoiUbOYyAkE3n0LnbEbNJopFTQdr7xBWxsRQkw1NMfHriV3bfwT7xXM7g4zL0upln7tdVjyVaGwLJFDHiNWxMCIqLizTZfRuzxS35dQIjB8nK1gwQv8h1ffVz5RwBU29cq3JIoOfCJ3Hp6zUTpW3rX1mFEdvH7BgnY6ZWdziDheQk9vPkLlhv98TjzU8e8YFMflOwaNInX+5x+73HBFnnbl/9skSpai22xwwDnRGYR3Hsk9m0oQWfrY+9im7cyQkHom9u9/NGCtGO6rniT30UBP5cRfLE5GXKPwd9YLr9LfYDqZBNyL8dHyIEwCYWmKrLMnEHbkMZ7wSqAdu55whLHyNEJLIxYLffv5k2cUF/SvRKaG2K6xDY0Nk
 fZSua5Rh
 Rpljm9ay4YEzboGeq+LwZ3Zdp8xBngUudCTBa/U1LS4wuZIU4cDRHSJz05Bz+/c9Phn9EUJH5innhjsPtZecQ48Q7aXEYp6Nrt3oUfcjrrlhmHKcjuG1u5rVLw0BddultczBbC4S+eT9xiDdtIdD4aWXFTbz1QlrqZasYJ3edRKCLBPr3WrAsPXilP9yRbjyoyw4nNlUTyMGW4TeyEaWFc7zsfVVnt9/aCp8PZOSJ0tpCEwxX0pcGLUMDO1fa6g6j3jD9CIA9lmkxxKjL3mDpFgO/t5/KGz4n9LReAt4duYbt3rTePr+6OjbjddDd19Rtk3H9bsAfRTyinJ9k485GZcOWWCHLhaEWU/GjOWYeelkHt8smTFleVi8oxAIvXI/Uzv0PQRuuKv7ngD5QNqWMll9XUfvO4A1lHIuocqdtgMrXR6sjiwAEHO/UQ3L1wvBCfHORNLivv2r/PyDHsJejCBa1rW1EvyP7YklXAVKIp0rXQydLe0YMiv+tVh3jjRagZZrMm5M/d6KBcxGUp8iresa2DgM05aSMtD9dAKO8Dddnwj7V3MBsKqWiNzFwdBWUPgSTbnm9wHGhi5JXu/2pzjLE2KIWxYGjG8jzktQ26Gd3c8ZiTqX2FhEXoH4VZ8Lx2ax8W5YkOQWOj+U2NoXLoFE2JcqGBHuLGmyq6J4U9KOvVIyeJWPYzmuaLIk+s8MaFhhMduHDHMQ7bb+f/oXwH/vAAqw39KbJB2TzhR6WMTnpL+LbrkO1LTfpyTFX3f8ulipx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1


