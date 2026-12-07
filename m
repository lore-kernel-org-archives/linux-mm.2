Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F236D606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aoeWXeCf
Received: by kanga.kvack.org (Postfix)
	id 17C846B05B8; Mon,  7 Dec 2026 14:27:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 153586B05B9; Mon,  7 Dec 2026 14:27:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 090466B05BA; Mon,  7 Dec 2026 14:27:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9FF766B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:27:19 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0E5581A04A0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:27:19 +0000 (UTC)
X-FDA: 85518170598.23.1F5B816
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	by imf17.hostedemail.com (Postfix) with ESMTP id DA5F94000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:27:16 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aoeWXeCf;
	spf=pass (imf17.hostedemail.com: domain of vineet.gupta@linux.dev designates 95.215.58.144 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796671637;
	b=ud2XnnMm60mEo4zZzopGYsGGlwQzOTP/y8XFoXG9fLsJLuTyOU3yvqqgislyIMei9ZpyAY
	PTSgdLGkVCLsPpv85hGVOHF40t4gou8xU0L7IOu3YQS1AW7+CDJ24/yo9U/BBHtiAFn+/V
	grmvfujKfXJj6XGqkevHhwJhVRW3Dxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796671637;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=R24eQ0jwoMbVDFshuwLvuRYrkDCgObjftAHeCuk6OOk=;
	b=hMh345Ti59KdzB4w51iiUPirzR53upOZJOOdse6mtZDoLSjIb2Vku68iwUNEVWaMAFOK5q
	mY1UeKOpbyyh8z8ZkXYDKbf8cMt+XEmUUkZid8C6UW36tNXq5Xd31V5+lpVRoU50wNfyQ3
	PDvcOLxs3f2fW+UtypUvVvwv+qIQu8g=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aoeWXeCf;
	spf=pass (imf17.hostedemail.com: domain of vineet.gupta@linux.dev designates 95.215.58.144 as permitted sender) smtp.mailfrom=vineet.gupta@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=s68ogY7JOGjCqUyplaTSJWQFv8oQf8c//Fhis9l9/hw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796671635; v=1; x=1797276435;
 b=aoeWXeCfiBVVmK7xbqykhLFu7I381bslflpHnv9MfltmV425OT+fAXlXsQb0L5P9SL+972cG
 MivCrXIHRykoVyhOeziGQ1ckaXqki6hnRodrQ1v2kXYm8N+IINOhqZO7rSwY121Da79M2rKmkTe
 cs9Y58sui22MuEZvVnq6FhU4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6daa77f3bd80307b;
	Mon, 07 Dec 2026 19:27:15 +0000
X-Mizu-Trace-ID: 6daa77f3bd80307b
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	bpf@vger.kernel.org
Cc: dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	chris@chrisdown.name,
	acme@kernel.org,
	yonghong.song@linux.dev,
	eddyz87@gmail.com,
	martin.lau@linux.dev,
	nathan@kernel.org,
	nsc@kernel.org,
	linux-kbuild@vger.kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu variable declarations
Date: Mon,  7 Dec 2026 11:26:55 -0800
Message-ID: <20261207192655.247988-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: q4mpma34fsid89f8trb7798fwaqogtx9
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DA5F94000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796671636-939725
X-HE-Meta: U2FsdGVkX187MfQBzKBw6nGcDlvHWKRpDWN17RjczjyywQE4kZ4NFiJS+cyZvn52sTbAo9kysAOeN0VOPYTwngTPkDOklDvZ3e+wVjK1ABuHcO61NwfnWqqjojfK4qg4gMuecwL2E79yffDNeV/3gLHxGaqJ3iqlmyFl8teGt7md/0dMx+dju+LYjAyY/v/+VsCGYrAtNwYg+fKP4h9DyVZBW0mgQaf5FMGlSHIBsr3tga9lvlVfr2FIbcaDOGVvx/nmPEBdSlaZpve2iLVMknWysrYeQSOxf6ky7f0EfSAKjYUFFYza+KV6ixcf6Mt2QTaCureR4bYYciTlEmvOEsyXVhDeOl2XSTk0KchHXLkrgwskEdnIP2BUc0Ar656Oc02Qau1PRb1FQo0h9HK3TTA88kns+pgn+Ao0D51yIJe8X6WiHSHQM7XhM0xKLiJ0ytlY+MpT4PwqKbc0yZxE1bUhxkAflBwLOcmwWBIvdS+6KKQZzzHsnywStcjE+8AG17/qMHxncqVZ4yT+uR3woQz8GkJ2wyw/i8uionUzXb6CS1JWUFipmNIHYtI29vX5w0crR/SDgYI1xxhts6vcJ8WzdcNUIwxuLljNZq9QuLgKrMQ9p2sa43ZVEGpW/KGRyFBSkhzjor8kpHYSCgpfJcgUoSTAIQoLErcvcxo1JcWmeojFBx6vMr4C13qeRaaUam7TmZYkrheYr5HoOo+eH/5CRpMf0xFIgOqc33xLAsckRevu9k+9z7v9JOqjMWL2rzRDCjKU3zDDBXdMdqjprAWHsDAdDlxP4lsThAowUsnD6p1hfkmwE2TH//5AVSx+ASYXpyQlLLcDQtQhgCmtwd9K6/HCd7NpyPCQlDarG9DBnFTeHkPn2TGe9LUBriTOpLeLmgkDysEwucMeBYOXASvUdAQRn8m54dDqgb8dApkE/mIuTB7W7ZarIkofLJnrG161tEhRqVgUF6BVhPV
 62I2s6Yn
 hVHGUMOAzVOZTtCb3W5enRo708/GvCvjy/MIuaEz1WYGOo9knExvcNNh5RCXMkuYjIwXeMDUMcO3MrzFUlnqs5xMwYevYk6Pyc2fGr0AoyIVZzk0ZPvLixw7Wbdm2Xpmux6wDjHGzmxMrGislfbwKyIKKYLGwdltW541stYu7KrgEahdw5bqzu3cm7lTvJlFmyXk6UetxtWXx9l/jysC4dBLT0rwUlyusbxZYwyJygKsq0QerOwKP5/VcZN5NM3UUMsqVCEzL8iIffKY1N/2Ju/3FjC7JlQ6FwYdebXuFDsaaXwnSMVsoCBcrfWlMx19Y6YGu51HGgby+8soN7tU03+gC7QrIYFWcIuecn5qFvEynAFQFIEkzxYVD1wWD1gV3cblpRT0AsJzFaXZKUs3RMo2P1WUdZpm6v29cFV7kHAyT0SHOBMg7p3VdacSRsFRHg5D9lbBuDo0ikzjXXapUhrx/fJlZBJTOvG5rg0rH8GDQIHTtwOSm0Fu1aaj9uR481ih1EkCS6TBPV5dapW0nOtPICr4+I0ikMIQpUDcst+9srWgZtxERfrR5DBJS09O5VoHN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
declaration specifier position on the variable's own type.

arch/x86/include/asm/processor.h has

	DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);

which an x86 defconfig preprocesses to

	extern __seg_gs __attribute__((btf_type_tag("percpu")))
	__attribute__((section(".data..percpu" "..read_mostly")))
	__typeof__(struct cpuinfo_x86) cpu_info;

and GCC warns:

	processor.h:232:36: warning: ignoring attributes applied to
	'struct cpuinfo_x86' after definition [-Wattributes]

which -Werror turns into a build failure.

The compiler is right to object to a type tag on the aggregate, and the
issue is fundamental: every variant of an aggregate shares one DIE, so
there is nowhere to put it. clang drops it silently and GCC warns.

The tag is meant to record that a pointer points to per-cpu memory, and
cpu_info is not a pointer.

And this gets worse: for a pointer-typed per-cpu variable GCC attaches
the tag to the pointee, so

	static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);

comes out as PTR -> TYPE_TAG 'percpu' -> struct bpf_hrtimer. The truth
is the other way round: hrtimer_running lives in per-cpu memory and
points at ordinary memory, while that record says it is an ordinary
pointer to per-cpu memory. clang emits no tag there at all.

Add __percpu_var, which skips the BTF tag (__percpu under sparse) and
use it in __PCPU_ATTRS(). The cpu_info declaration above becomes

	extern __seg_gs
	__attribute__((section(".data..percpu" "..read_mostly")))
	__typeof__(struct cpuinfo_x86) cpu_info;

The pointer spelling, T __percpu *p, is unchanged and keeps its tag.

A side effect is that an x86 defconfig built with clang (not GCC) loses
140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
3360 bytes. The reason is that before the patch, the tag on the
declaration also tagged the type of the explicit cast in
__verify_pcpu_ptr():

	const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;

clang records the type of each explicit cast in DWARF, and pahole
converted these types to additional "orphan" BTF records, not referenced
by any other BTF record. The verifier uses the percpu tag only on attach
function arguments and struct members. So the loss of these tags is
actually a net improvement.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
Changes in v3:
 - Rebased onto bpf-next. Context-only conflict with b07c1898b0e9
   ("compiler_types: Emit a BTF type tag for __iomem").
 - Cc kbuild.
 - Explained in the changelog where the BTF records lost in a clang
   build come from: the cast in __verify_pcpu_ptr() (Alexei Starovoitov).

Changes in v2:
 - Dropped the "message is confusing" sentence: GCC's "after definition"
   refers to the definition of struct cpuinfo_x86, not to the declaration
   of cpu_info, so the message is accurate (Chris Down).
 - Dropped 2/2, "local_lock: do not put btf_type_tag on the lock guard
   type". Only the tag on the typedef generates a warning, and that
   needs a GCC fix [1] anyway. The pointer usage "T __percpu *" is fine
   (Chris Down).
 - Rebased onto v7.4-rc2.

v2: https://lore.kernel.org/r/20261117220824.609017-1-vineet.gupta@linux.dev/
RFC: https://lore.kernel.org/r/20261110012235.1024461-1-vineet.gupta@linux.dev/

[1] https://inbox.sourceware.org/gcc-patches/20261112191815.884167-1-vineet.gupta@linux.dev/

 include/linux/compiler_types.h | 8 ++++++++
 include/linux/percpu-defs.h    | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
index 8cfa555664e9..0d6bc569bf67 100644
--- a/include/linux/compiler_types.h
+++ b/include/linux/compiler_types.h
@@ -50,6 +50,7 @@
 # define __user		__attribute__((noderef, address_space(__user)))
 # define __iomem	__attribute__((noderef, address_space(__iomem)))
 # define __percpu	__attribute__((noderef, address_space(__percpu)))
+# define __percpu_var	__percpu
 # define __rcu		__attribute__((noderef, address_space(__rcu)))
 static inline void __chk_user_ptr(const volatile void __user *ptr) { }
 static inline void __chk_io_ptr(const volatile void __iomem *ptr) { }
@@ -68,7 +69,14 @@ static inline void __chk_io_ptr(const volatile void __iomem *ptr) { }
 #  define __user	BTF_TYPE_TAG(user)
 # endif
 # define __iomem	BTF_TYPE_TAG(iomem)
+/*
+ * btf_type_tag records "points to per-cpu memory", so it belongs on the
+ * pointer spelling only. Declaring the per-cpu variable itself puts the tag
+ * in declaration specifier position, where clang drops it and GCC attaches it
+ * to the wrong type, so __percpu_var leaves it out.
+ */
 # define __percpu	__percpu_qual BTF_TYPE_TAG(percpu)
+# define __percpu_var	__percpu_qual
 # define __rcu		BTF_TYPE_TAG(rcu)
 
 # define __chk_user_ptr(x)	(void)0
diff --git a/include/linux/percpu-defs.h b/include/linux/percpu-defs.h
index dbe3267a0a13..f53fc430aaad 100644
--- a/include/linux/percpu-defs.h
+++ b/include/linux/percpu-defs.h
@@ -45,7 +45,7 @@
  * that section.
  */
 #define __PCPU_ATTRS(sec)						\
-	__percpu __attribute__((section(PER_CPU_BASE_SECTION sec)))	\
+	__percpu_var __attribute__((section(PER_CPU_BASE_SECTION sec)))	\
 	PER_CPU_ATTRIBUTES
 
 #define __PCPU_DUMMY_ATTRS						\

base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.53.1-Meta


