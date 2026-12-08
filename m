Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6B91606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FWCIghCl
Received: by kanga.kvack.org (Postfix)
	id CD0866B05B9; Mon,  7 Dec 2026 22:45:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C86726B05BA; Mon,  7 Dec 2026 22:45:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6F556B05BB; Mon,  7 Dec 2026 22:45:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 473C96B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:45:47 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BA987140A81
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:45 +0000 (UTC)
X-FDA: 85519426650.16.2FED41C
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf14.hostedemail.com (Postfix) with ESMTP id C7D09100012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FWCIghCl;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf14.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701543;
	b=ng3l/vYmb4Dbnv2akYKp6LICm5VMiZhtt1kLKZiIFoHtr9qAFeH7gJnY1QrqWoubgNvkd8
	SrSblS520J3n7W33JY0VBnFMoHU86TEylAo5CDS1aeShU6uRVxZ70/657vijyb+LqGVcwX
	smvVofov8TTlAXnOst+621VDx9dj1P4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=r0XVQtIIUJVDBgUHDK9myx9Xpqtwv4LhhNqjatGppnHeAvyeg1SoZcCb6goXah8zCR0Zg4
	likLEmk69d4ZVkj4csrFXiEEQ24rea+3OzfuZ/DwSIkFCcmTXOGXXwxWAoyr0qXQdgZFLK
	MzVp5OIO86nCgLjUkHX8NKYn/g/vvug=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FWCIghCl;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf14.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so3261215f8f.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=FWCIghClK27pstw6lv90djLpqiSSPQ6aoBVgdxHeE/dmjDKeHgSPfD2C0KTzA3ao7P
         h2HZFYTohvJwiQ4i+q6d7Rnk9IcVqK+76oxYC0F5m5BE4mNCdGr5cjCEJgdlbFcPz9Pe
         dJYne7x1d9IvzbaqXUy17mUFmNBb0wSPk1hF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=S9rJvVuyf9DDf/Cz6BeLnPb2YJ1bTCscz8/9r0wMNIJRappIzRhPnX5lfvSo+txT7h
         uXagRz3l8BFNckNj0S6F/uDdOfoAj1PRrdUgPq+3tVmSnTwKYib8ILYCEcS4SLkmzUoj
         Xr7RjrG5zUFXUHRW2D0yVgAufUPnzhjFSqv7Dj4U29FDEyYKzMvRbNQKNMq7r62G6wt9
         Kyk4bL4bP+gWudXeyrED64nGswx5SAIAZK+fKWp4oB+HWsqahM7GqoYqxfLgPkTusLz/
         USUniRXdxNhbwx5eDvGKgUyRpXbSKtH8eGSBj8jHFPopFJ7Fhoth/fJ6T62t1gFZIwLv
         PVvQ==
X-Forwarded-Encrypted: i=1; AL+hErEjw/UjFH1nZ+VoipfkoH6645esvS9/zUjUtKQK5TC3cTms8vjHh204Gt1PUoqOuZlU7U6QJP7s7w==@kvack.org
X-Gm-Message-State: APuU4Z8DazB+aelgJDZb3f6S688Q4r8VNVTTZFOmtP+cY/lQtLJs7ktz
	Gh1ai5Hovvz6KolfTw4OeorccVJ9k1bloEx+Buasz1YZ7MgOUkiCFYqTUPDoZPW14o8=
X-Gm-Gg: AZFdTZe7vUvB6y487UXl9P1IHr+V5oO5uu6JnJNjDZMkRfGoP6G2rV7UGEOOo5eoDEw
	PuFE46wAK8RZmBmh7ULxVj4C1GXQcdcjFVL42XNJ+4Q7L7cw3C01QfPJRTkQm9JSawXUxegalH4
	BHt/AqQh6P+WXJTzI5x01RuYwEnCzZeyPBz0+QCWz1wQBCA21cnvKuUthEkfwNTQWRJn8o8MWHs
	LM3busbzgHo1to3jG1T7BklygLxkfmv/xMvf5EPkrqDn11LdWHA92bgZ6WWysI+BBvQ8tMCahX4
	TzaHU3JKRZmCFJ45mmlSzJDUZziQt9vE3TpzO8lcVxG8VtfDoimSs1QAlpM8vBOH9oT8fBznnE3
	lye6UyOrJQv8NF8ARneCyRX/J/Y9vZbZAUQeEmg0pSM2fgypNTrGjOCMD6Cx9UIz4YfhATfMYR9
	eMJQwNnDeTus5e6j6gsxAN0HiPmJlV+eX3faC9ZmdYxCJ21rG6oMsoIHorM/NTKPNYncZ+pzb3m
	iwOG3by17X3PvD+HHhEXRWxPKlFxYBlaxtD4n2l+2/KE4c92nnGJxx6RaIzEbeNxIffK7PXdtP5
	SQiSXHLXOwxTKvJJHEYN04rjlRbNrf+3RKQaRfrpejThakkifbPEB0HJjcDPj2kg5iGrtWCdbbH
	rmtbkz26LPu3sJjXkTOvbkibrhswnJteWOWtQXxqUmMxYWKv7iO+3+NEGSsaL9TIuNeR4g2rfJm
	gEgwxUX51MC8cmcfz5Vll9YyfPvH1EQtFAJJ5DMSB9qeSkdxBnbyh5k7l6I/zktDW+xxd4ohe1C
	HKxLoEq2Q==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cfxopnfnx4doae17iw7prray1xyz6zog
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: C7D09100012
X-HE-Tag: 1796701543-744994
X-HE-Meta: U2FsdGVkX19U5cb04AwxD4znJ04/onNTEFl5rYECcYTaQU1O/7uvxW+FqpfwtMYtaKtCyQWQD26dzwr3+sVHT9g3TOG/6lS75UfnsD3QbR0BpUxtFbQSpZ+mjt6M1YjD2oV+/23zphmIC0aOTxzDTROFA6mVwhOlMfknRbAoB2lYofXsmLwIJ3ZAwhGU+jXsMZI3kKvsUqzJSZxoGX2UXuUHX19qJNJRudXMThaCJeqy44mESovk0VGTZx6s3/3WuGdP8SED7qxm0+xNJDD+Y/KGwGewBIItu+k0vu0XFInXh/w2BtRj9yn1F7ujgD3dZOSySiO1PRHWpwdXMs5gaJX8U18Ss1s7eVRAe4wR7MBrjCX7SDKQB//VEJluUsrE5A0upOm9P+GlXEK91GJg6LxMQ4STK7bm4Y17aCfBJClQPBCGeFjgXIcDS/O9KWGSP18m/uYx45XfG1Ri3L4BgHmQ3bkLaVxMuXoa3fWPHuqy8IJDAWIWq+Tpy76IYk7UsI5RzBxQR7qpReh+MlXIxKPCSZj+TMXPPvmKUnlJFnHQnaTxg2wZOBKhrUlYKmSiRmW3dRqocsQry1hP+t4m9rS0JjBsdhN2SgkF4JG3IEciDEnfmlBX0ilRtbvRWlrFAvS4AiWDRHgJ9EQi/KLk1P5htlbafAW2sRqmEpPs31a3goxCnqWQrMIDnqI4FSkn7zmk2voPe2n2bXcy045PURZXrMjWrZxlSAhE5H3vb7pWMF0YRUp4iraB7ZoPKqVlaUErMPGE42TrCvHinyua6BFy8oIK4cT/7pG6rxth1oSAmpYdAyxXtexSSs1Smm+oVR60L4LzpKt4wrkmi/SILVKNMFdEqkBSnDNuY4+PA1i6AR0L6jgw37iAs+xsKmzt3saF4I8XBTFWRRt1S2HjtVvuu75q1ZtsBVzRknGNm2hiDQBb43hpkdJVZ/nzOJwoY/Np1s9nDI2MIftRl5X
 SDGUu2N+
 XOxKj6n2kKefCCjt1BeUth/MxUe4orpiWw72BlXn5XuoPokqG9gN2KJ2PSay6xKk78iLWTgtK6AS2K9Ld2LjeGqjWn+Nehqk9jJy/lp9/14LuKS2C3AYZkRrlTtMWhC2qFPwrVRBJmvRTnZZgHINmvXa9qoQR5Ml/rBgbsFFBXicUlZWeQlvyaoWQ8qdfYredwPS2oDXSGEvzFtXcQ5yLUpQ8HaYUIV+jnncapCvoPh/XMp0FLZoQhBnUzq5qxtw6YXXG9UMuPStfIPt1MCQ7y0LEYGCktHi1XsTsnl2t5Qb/5kSVV1ffgwdt5Irartvhk2xBim7jLlUJk3qOp3Q7C89M/VQTJ2PgJhJWI9v8IuPpKlVLmWqffBiQER2wk1y2m/yn6bobPSMnaLxC8W6E3uqqO6yDg26pUOSWr0rzD1vDAqtPzucpasDEqvgnLGx116Y20jIRRwWx1G7xBL7eoh7WH/oUE6RU6IftVb/+/B/+mDKLbucW2soZCSnnxn4+to0fzhTl8nUAbYVt03LOM5xOAiqGx53iKvacYdofoUqjK1VvMqJ+U3F57ZkB7mdkaKiBD8mobl257QPwU5tD+s58WOldBGbg1G4j8Kbk0ltiXf2DQepiwecLidaypJHtiAIRzGIlpl8665GcyaA3/jl/yg2+Hs3VFU7GjwWoNM9i63kxIngs6RcQ0KPg5XmeU3n9M38aEIUgUSn0LJ70TYxc5RTw8i9LhqVdxIH/BnEVmIqOgUGgMh6uHdqhx3vBbVLsOpyVJ04Nbbdz3dH3VaO+r5JAl+MwGYGD70BhoVMKci9nHafNRRMt3LVvpaHC4mw6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1


