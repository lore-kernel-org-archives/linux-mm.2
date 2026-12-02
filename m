Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F24F1606A69E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n27ukITD
Received: by kanga.kvack.org (Postfix)
	id 137906B05C8; Tue,  1 Dec 2026 22:16:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 113086B05DA; Tue,  1 Dec 2026 22:16:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 024B86B062E; Tue,  1 Dec 2026 22:16:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D23776B05C8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:16:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 772CD1A0192
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:16:36 +0000 (UTC)
X-FDA: 85497580392.23.63DFC37
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf25.hostedemail.com (Postfix) with ESMTP id A1352A000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:16:34 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n27ukITD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796181394;
	b=U82u1fB+xyZHV/Zcqgt6byF7gptXWsK3TmOT4/jfXsPK/QNvXUSQy999CtgzYzycISRpyk
	pbQpm7M4YH7ukklK/vmnk0mOakF+6ElOwEBCOF/VafiYKbVxZwsjRawCdai0ab63UUIWMJ
	kbb/HMA9jpVVG5qz6VtgJXqrjLyUnbg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796181394;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
	b=2qgE2WehIZD6iPaZLZJzSACpOgda4/xg0y+W+KvNjnamsOfJ/yM6efbu0eERJGzLkEDNSp
	kM+8XJnhr+iEc+o6t31Iyjh6bRzhib7Cm9ZjBqGK1WxRQgmz6K4HN/T1LQahelvAEDiRBB
	Wjv3PKqXGeJkN5EOCFAiMKdiKpKzjlo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n27ukITD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e47347279so7644002f8f.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 19:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181393; x=1796786193; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
        b=n27ukITD3fdNzv5ajqGhDcP+OpuGgk0V1B1ZkH2BIlksejbnNlaXvWObVi2Ky98N33
         +kGYgHyft8OArZ4wG+cKa0uANtvdA1L912QDzI3HFi+6nVHnnuCe6xcxZvoUIuJFdS0y
         QZaIypzJaPcp3flBjP0hHWbEFpgYJnvihaGWDUI7MXTPJ0z2OphLGOU49+6S6ret5AIQ
         DqsmR0vjMava33SkcQl0XjNAP8h+X6ttmWxJU95V7VAS32oTqF9ReRQo8JcFHYyuVLQa
         qQOGASZ9Gx0IxNz1nl7ft0oq4h5jDcBk+ON/7KtrYalnxrR7eszy2Egea7SVwtDgVMWO
         zlag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181393; x=1796786193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ch7s84/4Me4Hq0XDZsx2f1RQA9KmpXNpOCo2rWowgx0=;
        b=uYsYw/b71UOkmoK8LtR0xJRqjIge0Vv05euJenSQoKeMZWhVjBlE5ZZKTRmbX4lV4Y
         /Jtcf9fl+ntLtte3bzIVh2ukvvquk2z6BdVZ9bb3J9pS5VxpYiTnMrtYE4Y3f/9UDrdf
         yMZC1X8V6uk/JXHs/+MICfAqnEIa6ZNwBuV5854LTv0bWGW0LhvZ7PVU0/AdqAEJHaZW
         f7JwwfwMMT3aC49Rx5VIMviFSngdwy0xtUMJQRG3yUPH5i27sTEd7IKpUZnhmhIKLl65
         IKZTX84Jt+b5wXjvReCBWUD16lOuTC33RmtO6j3sqTiPC4A+puIfQxDM1hxuSEvs/JO2
         EiFw==
X-Forwarded-Encrypted: i=1; AL+hErEw4KscSKK3FKYpy++QddgTNfEykY2r8OVjs70ZBdVAqYB4ewKv9fW5Zub5Qj93XsVYGErS1D+gRg==@kvack.org
X-Gm-Message-State: APuU4Z9HBT3rMfIibVp1u08B9N4BB+Yr6ZP8yi/oXFaZRHfbEASvkH0p
	GLjjWM+qfr9TUEa2s336gc1EoN3GZL70xkWpFfwMge2H6tW/j5SZD3jA
X-Gm-Gg: AZFdTZcjnMXcO696uAXZZ0nygxE2W6D3KOAY8pIFVS+uZKx3T2T95u9e0TuUGgvdhxR
	kvgkyQXD7vzJt/+8frPT+QVkwy0iuZqtN4d9AkJiipvT679YnrKJUncUsC1X/uW4Vs9Ryw5HGEc
	mR7u6t4428jFB01Pz69X3sAaMo6iG+CDAnbmB0Wv0e6mTuQ5MUsHg3UWcySMF4zFpy67drRTZKQ
	aLelgqvMHMSED7JD5g/bJ6FUV/yuxZ6Ff6b9xIXZNB1t7C2DqyfHj+w+zLy6TDpo7L9VIbWJXv2
	Uamff+uojmXlTKNtec2zKSzLBH0hxC7sDt61fZu97Gd9t/V9afEhlnh+p4Ay32/v39FBscZmJFV
	kDRboVaPjRgswf5vKbEgx8iEhnArBKi39LRDwpT29ZlYcJHzsB34CRtYmm+r6egrnTTzB0Lc4o1
	KBwofJC9mZeG7da/uLJ9fvtSbXJMyxlFCgK4nI9nU97aQZUZOiK68m/0s6lAvhb0rptb9io8VkD
	8P+P8sFGiR7fgJ6A+dhqDubETT1wee0Wj5dKSx5KZajFy1/6I7kxJ22BtrLuVaR+cWqG6VKcNl3
	b/HjX1KsynCDG6pyjshUYJ21dntaqhJ9YNlBQw==
X-Received: by 2002:a05:6000:2883:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4abb3678d88mr66997220f8f.13.1796181393265;
        Tue, 01 Dec 2026 19:16:33 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:32 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Kees Cook <kees@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 21/22] coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
Date: Wed,  2 Dec 2026 03:15:24 +0000
Message-ID: <20261202031533.1665444-22-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 37zfzy6etckpp5tacmy68q86aepwx9no
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A1352A000A
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796181394-320348
X-HE-Meta: U2FsdGVkX18L0ctbFbrCeq5vGBjj0AQZTdfsurmwXK5FBAmsfqd9OKGeXfcA5E9HvtXhuF8Ttjmr1tcOQht7sMMSye4Jul+DjKt+HXNogj9JFvLcekNaZVtHfWgnVJx1y/TAG2SIS1cygnCaoA7tYJbjjlr6fjrwaI/NK2KKgrNcFZ0GTwjKxpUCjsiPKlskblEf/aSjHqtkiGRNjQDkxspV/Vy7oMAgDquzqiXmwJml65mTwuv1p4m6quM1seM5IPSb85HoaSNx0neCHuwcztiK5jp691XNoa3j5pScWyyfvBJrr9kFHXC41fSpa7ONP/Mlez1mpAWxP9EWL5bCLqJtclpaq2zfhetlRhhOAMYx5bCMvSrLt8Ob+namJ2MTv9Bupu4Msh9OkYKVV+8TT0AO/38vuE7RmMqrUgRcv/4akvfzHrqqRqxYYpkOUmnYoTG8oFPx9RgYeAK/SFlagbsp5LzXBcD2Zykt2tNawqsKN2vb9e7p8YsKyYnIGFnK7fuqtQ3vykZCoKBCMkBgFAxH/Xt9JRwkFx5+VBg36+T1u9jcQM6LHMTMSit1C0972zAisjd14+AR9wyryQe+Vu0VC2YFZ/nB1w+bFYJjsG1pUOpffNf826tdMbbuRH+sk2WWCgxN95/iogmBGVewVA88k+H7qCgU4xmbF94SePO9quzaRO9RMMEfxf/6VKCgh7oMe5s9nggVo1hr68gyvk88J4tHjqtjd34b9sX5iXEnYdSYB2NWgu94JLvwy1rRsTrafHuvDRsT8a1Jvtg60JCUwubFjxgTIvTMV9hXvilTx6t3mTZe/XAK3mPTFbG2EnQwNCq3NP2NqIC8MEHDeaXemhi8DGiYhVThVv8DyzER9RCKMB7+MYePcPxsMqZtB5jHj3txELR9c9g+0T28fIR/kU4VcdEQygAGTW1f2Tk9gJOIcltiqp0F1yLfwih5hYKkb8ezA0HT3/y0B26
 rP+xGq7n
 NLvuxkxyXvia2jbKEc5+sDCE0GlbkfSHYpBseaDVRdzm9WI1LLtBxlO8B61I+5VT6uBBMwN2ad4LUJHklvhTYiFVwwxPSFV1RQRm2Co64x2ccvrEr2RWZl2MH2cJdZRmIs1K7BxBpFix9lYV1z+aLJXDCa1aNwK+dMFbP3pbPRNFBIgnfshz4hBJDYpUbThYPw8gNARm4jL8iLP6B9eMkt6i5Zlpfo8jUcdKeWjBk0SjxWqopLihOzn+g45d4rGOGaSSIi/jJOGzVN+CVKfA1KfDwCiufqxpaAMHkrcdNhYjzDu+nCmfIpImHTZTs+9ZGzYLp9XQaxHnyHmBDjDDBFE4t3RE0/bvkqRLruMFvtSO+EGFGEGgykoHfp+awIEHhmy2uoFQ3iWU8qoGm00ZWMWCJuNe0wd1p53e7gD2EjXunYA4+GxzBXdKfXYyCBnFye7uzh52ep2SKTqRouCCJ9M5A+ri0OBfUCT3Ccnrz4lesNJoKJL/WSr4osvT/MC8XJZiA7lsAjQF9DacRoGqfCEXep+n8JLCOrTvkWt0oWAqwUhDhQdpbkzRhORl5uAcJBq5z0RVSdXRCO3eDSvp2X+m/QSjA/NqvyAK4vP/QUJ8SYvnMx/R0IeDQLZ5e2Fb6qDojpnHs1ckDRfHO5foXzscJXs32R84wq1bc3sTvwsy/zJONUtZqrGXpt91oJ/+3o4tfwJZOMFSHYgC7uxUCSff+/AKNb8OaP+cC2IV9Pl3/U7O73+j52h/dLmKchfbbYJOnVM2AfB2pj354FsiEA/djlQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot size the static zeroes[] buffer in
__dump_skip(), and some fs code must be reworked as well.

In __dump_skip(), size zeroes[] and the chunk length with
PAGE_SIZE_MIN. This is the old PAGE_SIZE when the page size is fixed;
PAGE_SIZE_MIN is preferred over PAGE_SIZE_MAX to save memory.

In binfmt_elf, turn the #if choosing ELF_MIN_ALIGN into a ternary
expression that evaluates at run time, and define elf_format with
DEFINE_GLOBAL_PAGE_SIZE_VAR() so that its ELF_EXEC_PAGESIZE based
initialiser can be deferred to boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/binfmt_elf.c | 11 ++++-------
 fs/coredump.c   |  4 ++--
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
index bf7f8f47548d..9adec104a211 100644
--- a/fs/binfmt_elf.c
+++ b/fs/binfmt_elf.c
@@ -79,11 +79,8 @@ static bool elf_core_dump(struct coredump_params *cprm);
 #define elf_core_dump	NULL
 #endif
 
-#if ELF_EXEC_PAGESIZE > PAGE_SIZE
-#define ELF_MIN_ALIGN	ELF_EXEC_PAGESIZE
-#else
-#define ELF_MIN_ALIGN	PAGE_SIZE
-#endif
+#define ELF_MIN_ALIGN							\
+	(ELF_EXEC_PAGESIZE > PAGE_SIZE ? ELF_EXEC_PAGESIZE : PAGE_SIZE)
 
 #ifndef ELF_CORE_EFLAGS
 #define ELF_CORE_EFLAGS	0
@@ -93,14 +90,14 @@ static bool elf_core_dump(struct coredump_params *cprm);
 #define ELF_PAGEOFFSET(_v) ((_v) & (ELF_MIN_ALIGN-1))
 #define ELF_PAGEALIGN(_v) (((_v) + ELF_MIN_ALIGN - 1) & ~(ELF_MIN_ALIGN - 1))
 
-static struct linux_binfmt elf_format = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct linux_binfmt, elf_format, {
 	.module		= THIS_MODULE,
 	.load_binary	= load_elf_binary,
 #ifdef CONFIG_COREDUMP
 	.core_dump	= elf_core_dump,
 	.min_coredump	= ELF_EXEC_PAGESIZE,
 #endif
-};
+});
 
 #define BAD_ADDR(x) (unlikely((unsigned long)(x) >= TASK_SIZE))
 
diff --git a/fs/coredump.c b/fs/coredump.c
index 82ef9d115999..e9658771c217 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -1442,7 +1442,7 @@ static void dump_end_record(struct coredump_params *cprm)
 
 static bool __dump_skip(struct coredump_params *cprm, size_t nr)
 {
-	static char zeroes[PAGE_SIZE];
+	static char zeroes[PAGE_SIZE_MIN];
 	struct file *file = cprm->file;
 
 	if (dump_sparse(cprm)) {
@@ -1460,7 +1460,7 @@ static bool __dump_skip(struct coredump_params *cprm, size_t nr)
 	}
 
 	while (nr) {
-		size_t chunk = min_t(size_t, nr, PAGE_SIZE);
+		size_t chunk = min_t(size_t, nr, PAGE_SIZE_MIN);
 
 		if (!__dump_emit(cprm, zeroes, chunk))
 			return false;

