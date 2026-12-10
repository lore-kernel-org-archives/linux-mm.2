Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40926606A695
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j4PcqOe9
Received: by kanga.kvack.org (Postfix)
	id E51A96B05CD; Wed,  9 Dec 2026 19:33:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDC106B05CE; Wed,  9 Dec 2026 19:33:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7C4E6B05CF; Wed,  9 Dec 2026 19:33:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5002C6B05CD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:33:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BF57DC0617
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:32:59 +0000 (UTC)
X-FDA: 85526198478.15.883ECD1
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id C244A140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=j4PcqOe9;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862778;
	b=2w4eYEMQ/40539qTNRHUHVN0vsSMVXXsJ89ecX3VD0p0fHdOiyJ9/RtGUytmPKwVLq3wNL
	LbytF45yOjnw6aLICjpQGgTs+q16Iid77VFa6sHrpfYt61QYJZ8QtyRkgOZy/LaRMIfgBc
	WObBApoTBznexpmXQET+4G0I/fpAwwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=1EqsG6FaxIKZkXUjcwQ93kn5X0eDD3Nb93Z/N2dT2kAHZPITcZ4wyktLqq20TfGpQY0Olq
	4BM4wIradlzibnN85bOUC7VFNjWODf6nnkugWpW97pNPa6z9T+JkKllz5pJm5kODVtd242
	UOb5nj1/Kz1R/XKsjou7tr5Kf+Gw5fE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=j4PcqOe9;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b32daac9d7so4131677b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=j4PcqOe9zWdGXKb7MMLTXZBFECd9EF9OtIudSog9K1+IbNfYJDIjcZGD4XdXJ3nwDd
         hFfbplcg/8aCl03fgjPOoJvvz5LyjA70k0vl/lkEHdxFqDundkIk9GZFU3CiDhCqG+N+
         pjOukwtvg3L3lLIlZS2MFmZvYWg0Bksponx7U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=CJvTH7Mhm0LpgoQVD/n9WPXw7AFwTsuopwhV+lM48MUgEItLqlpvYDU5r/SMGu84vt
         ZdTFXOOwkqPNnc01D2AV4NekewGdIwZ2+kMQcXWF/WB51ammrxdBArfOMRQ3dEk13Nyz
         3KqvNPDXdjgMM6dMFb3hF4V8W9+n/Jgn++3N8SUPzufDgx4Hg+QNBjWeb3ZKY4SG9B1m
         fykDLRLVH0lEcXbxCGBUg97SunxMP0kZnECmf/n/yxvEKuvQkxxhDeMWuvXkNvipA9bF
         k1unv+Fo1CrBPSSNFmToKu4PT/QbTSfb5OOjctUjNpucCktC0PcYiAnNfwc59h/UsO1x
         bsOQ==
X-Forwarded-Encrypted: i=1; AL+hErGXnAL/kb3/0n+Z8JpbSFMGQm7YURg8CQ8urCpIlAYNR975kegnCRo0phXZWhxCP5BlUc7zKoIBKQ==@kvack.org
X-Gm-Message-State: APuU4Z+QuGpyG+T1KBX0O0jIHFgSC690He8EhmHaYB/EQY0m88BV5pQ/
	fBVSb9EIzaonazyJB7ckt0OODQYpT+n9hlCUvM9SQQsv0wtj/OFN2EbeUcX7bNPEvUE=
X-Gm-Gg: AZFdTZfwfsN6iwRGGhF1AGe6OQokStFdzso+V6v/2jHOm6WpUcRLVJVQD2/x8agz9Es
	O9O7sLGa0fAle/7BaK0ZbCtIV0godl1l13TgZhJ/bM4SbqJNhBpdXjJPh1cFLVMSPF60gU2Ars5
	V2N5NjUDCMo2To8/Ppu7LfOGpCJ2Xuzn2T/BohfeALCEWN4dx/cVCPiwpTuxH/NBTVMgIx/1Uyg
	D8clkYpIQzK5TgnJ8jAHPMgGvVhJlBz/x+rKyv2l2PPOUiAuUq3yjxB7O3/w7sb/6xXNEfkwBDU
	imd7WGb57XCtzUDUZNl03QIE910xANrMPaXdl97Z5NSrdkYd5Zg7fKEAGk1An6WyVmjbnV0BsFG
	MtKAc/6dHmALNDQeAT1lWSSl8J+uguxtxXwLYb2MD1tENznKgjE5bGy3pZ6CRyAaTaf9EgxuMwc
	gKW0fwNdEk3sFCH2y7X8AzYqOmQvQ+nFEQtsUslVijGMbMiMTcRrWU6sYMqYNlmndJ6ZRiHF3Rv
	MBt0C9ZAZ6HG4n4J/PYD96jOT+Rn8aWDNQct1KB58BrwwFw4h8O58/7wagX46LnWPWigygRALvx
	kyhI1EhbyqsAg1ZCQCzWJbGu1ZB5cO+zmZfbWiG7CUOOwjkISBiDNDGk+5rjh1FlpYg7xwspLcm
	H4VyVMDGy7gpP67UW3ZC0TqaBXiTGBhUXS8cppYkzFJp3jAwwMSVpxD4RTKCcWSYYolcB7mrP+r
	lMF3Wdr22PjLbik0/qPVjLNrPc+EJgNc3rvaN2vAcvlA7G3GAWUDTHGDPhlEzFa8nyU0nli8EXk
	LM/EYjpxxzOE7wwVmo=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 4qd59ybus4rn85aw6izi365qdipyh1x4
X-Rspamd-Queue-Id: C244A140006
X-HE-Tag: 1796862777-534381
X-HE-Meta: U2FsdGVkX1/22OJ2geSUOe+cC6PoQV8j0OSvGnaOzCbHNrtDpEqPuSa/3jStV9dn3MnZMOakzAk7guBWv3pnv88JFAgjiqxWegamqAD1xHFhmLdSTn3U/zlrXLxOVI49eN0Ge1LaY3goimS/i2qrq21UF07vpCb9RXC8APRvC4jmg14H8suXjkhS7Lq5tBWs11Oj43XAn3IoIOvQo1NZIRZM+Akv/VK87eXz7vPiD1EUEpS1HoseJEwqpqT1Uuvof5gEvB29x0FtkLArRZYYNkmoKC3ARIeDd1Ctgq254V+Ark9g4cCWRCLcDugc6pc3qCgzvfx1raqkKYwQqPL0FJpslAe2WSUZ72m5+wKB2tqnG9c19pgzMo2TREE2MQpoWqiRFyLtH4fC6+Y0xcpjT3XLZpdLs1TPv6P+TGDIiO0X/Cdlx7LySzmWO+blZJYHSWPf9VzFlEgp+KpwJ2u7kas7tjQ6lv9LFXuVH79D2dp+51AlFQK7oXUY+ovanvu05Qj08RU74xwuREUK0lx6Uu1lx7GEgY/6L/J27nXOs+wulGEGMUC78i4BKZJ4O5z0ztydPK51iI+ZfEPTTlxptB3cH3WCc1Wn8hpteoOUvvV3+3yMwD1QSlSMYd+gKYkOdYuOCf023jUJxhRnTVX+t5tsnef4SJ+DqYhAR1jmCLs10jqBRDTKgTco55q0lJTBQOxW3c3ZNuBW0gcat17c7iHAm22S5y2Kl6YbXVky/AllVCkQY9uVBlkzLomanmIk8N4y0QAv0ep3Qb5XZV4SqAW+0IM2bDbDoCfIChU7JX5GcfZ/tvQsVRzaO1Hlu9wBMqdzvOCw1o57Yi/wyzUHkGv1i/bpLiLFzg3XBLGCP18l82NeCOuUB0M8JQld55LKj0cF/TIoetfx2x0NdXrVPOLdBGQTW+8ntF2EgGE8T9xJ8b2p0OUb442chaM4wD/NwQopq5AvdLYC0p5yDz8
 TWYqgE1T
 WG6ykT3GAcacmQ2E+46vl7csgi4KtyCSCu5tBIMbApNs2gNe3noTX/HFGbmH93Qi1SSaimdB+WZ+fGFZMqyA98y6riqKF9j0OnTawvN0Em6vXOhEeuerB6ZXbHYc116cgRHBPXBl53Y8RxN7km4a9BI4R7aS6BXC76vdU5F+VWWT/pHk8vxjWvNKZ3+9Y4nBztWWsNkNmRwp+m5GXreckk8nbGa+d/J12LVY8pHTJfROrpHTd2ufWwAwRFdosHRAjCmBue/Xtse4HpU5ClU9fgAziW6d5utridgbEUvZVgEryIK37pXHKqMiQT2sMzN2lzEiryXzSzYMqX7d7/woxnUMCMOkU0ND8mFh4ouOu0yX/Z6AtqpH0QE+qnbr8sOw6Lm9VB7eJyCON7nk9X2bGTVIlw5GiBwiQcJdqkCdolxGWpsjlCzIN4sPJxHmXvO6xwqk2v0AIdjnQvQe8aNZEpnzDQYLQzjoP431w1K7DEQUbGPJsUY/nXik2Ib64m7cXd/B8ccy7TiTrIw3m+h1WTbZ1LP4Qt5gmuQgK9WgnMkqgTaTexY7fIosNcifhSiHEihczOc4hI9HTdq8oXHlouEF2sEhS3LhhaLcERhtqoEY3xiI5ypqJShuaoRM4lgoKss4VBksZOUkx5t86QzZ3igFXf6vsEPcipUhXjtjTfYvybG98YKomT20jhH/U7mWGMLNUA8Ecz0ULcb8Ie+SrvUeO5w==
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

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1


