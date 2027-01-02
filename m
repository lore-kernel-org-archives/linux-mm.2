Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47198606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6rsIt3R
Received: by kanga.kvack.org (Postfix)
	id 13A796B00EF; Sat,  2 Jan 2027 09:11:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EB956B05B1; Sat,  2 Jan 2027 09:11:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1BCF6B05B2; Sat,  2 Jan 2027 09:11:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CAD5A6B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 09:11:02 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 377BBA056D
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 14:11:02 +0000 (UTC)
X-FDA: 85611722364.20.B043752
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf05.hostedemail.com (Postfix) with ESMTP id 5485310000E
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 14:11:00 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I6rsIt3R;
	spf=pass (imf05.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=olsajiri@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798899060;
	b=ULL1juO7iVMbLc/I8/v3CkiAMO/07a0GtIVDzwfhVapGIprn6ehX3oRE8QuJHsasIgEDpr
	aJaXXL5svkJTa+6G2jiWPe+tZnFCBBvfEYkK6KVKgNdMVp+rn8PI++GvBrF0dvehYlmhcv
	7yGKbr9shV6yu49bvEGFK1z3t4gw2yc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798899060;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x7v3FWcYxN/4vLMgFWUbwm4EgjQr162mMxpyk2HUWno=;
	b=1jp3BHh9E5e9zVhjyCn2vD6GXrAsGegQ6NiQjplB+WHLgcbYtytD5z0DRHXQC3NcnuYEl/
	+57as4BzqOiYf0mozmTueoJgYrhy8Qy7+Git8ApyXQxVyjjLRxaGbBBSJcqY/GQbdH72Fr
	2Vgw11P4blBcU3y/iNiTRXdkSOCU1/4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I6rsIt3R;
	spf=pass (imf05.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=olsajiri@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so5009560f8f.1
        for <linux-mm@kvack.org>; Sat, 02 Jan 2027 06:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899059; x=1799503859; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x7v3FWcYxN/4vLMgFWUbwm4EgjQr162mMxpyk2HUWno=;
        b=I6rsIt3RzLP2wDawHWWgKtTmYPFnK/st51ogmt95F42GPaUMCOGnJr1J4/H0s0ZGe5
         WwAteiXpfDckjqmlnl6ElvbBaO4MEs2JKHMjHiEDfX4MwpL+ZTxChgQS+IOC7l4FYVcn
         pKSe98p68tmgxs4LnK0cWZSIhFFtbQx1/sYf44nANXNEu+LLCQbyC7WI6QhRHTs+zOIB
         5JMwu9VIh+UH4DdDHTY7ANRZpMdlx01LQc96JZzOsXB8rtM9oVKFCYPL6PRI6d9l9sfg
         8mcljAJqfr3KKjbOQNjZEWZEaCpCOs4y1yb/kJXoTKhtrbEKPbUr7jr79sjBq7fXqm3D
         hqMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899059; x=1799503859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x7v3FWcYxN/4vLMgFWUbwm4EgjQr162mMxpyk2HUWno=;
        b=Qea4/d0kNSyXO3lspeGmb5D/0ZO4DaQRQ9ByGJh8MJnGmA7n2CmIT5KrBJ0iPUM2kK
         gsNB3/0ddavZAQ3vtz+g1SgIJ89slRWx329mAdvyJAvkkvUCehCdMBKPIuQKehOJuReF
         7aqA8Wyyx0zievywJ56xc5T8wofi6btxu3aITLcJwcfG5q/9NX169hm9UHuE6dCPLqaZ
         CpI0suwHG1PdHyT/sHUXkOvTDbxTrjWmR4z4gV8bs2g3eOUxS0VcbNsAt1lNBAJb8jX+
         bQUJXokaWpSSb3vZMYBrgRxN9zHQinisCB/L0kXx8n8ikKktT3EH6FH6Q5KvHi2FMXx3
         stZg==
X-Forwarded-Encrypted: i=1; AL+hErFR6NlJDzJv/w4Z8JY+qDnsSarzR7Uvgqis86rjG5oQ6rEw7qBplM3WYylE0ilMWk4uxuh7Z7u/rg==@kvack.org
X-Gm-Message-State: AB4q+uGdeevc10caVDBu9UBZDZRwk7PoJYycSP7PouTi7emYA2m/mUBE
	ED10lr+KXE77toiYO5kgRu2IzBhimxqq4HYbPN4PD0DKJUrENkmP7l6o
X-Gm-Gg: AZFdTZcmfXlsf3ZvQ4jpMUImUyYYK0DuqmJy04Ko9WHFAv+tzo8CHcIb2m1QsVvcErI
	4SEdvYcj69QPQnHgEROw0YFvoO0H/TfGB8nCheV3Rygmt+U6WkupFHNaygUGHtxRdeclEHaVCpm
	Ot+f1Mo8xVpxXsjnznXgneLjzNPtzDDwKwTu4YCU40FYp1b1fY4EgmYZ4+RcTGzXLV9puS+abdo
	07jeAppExAIqr5ZIo8Q3Iz6W57xcEjML2T9BRWOqxPwZhkLlfKD/Rw791qjCA/WHyDZB55HuPV6
	gplhv0qKzT67mfsCpuqukE0eaduJdUS8ujkiN39iR8aumyyesLJi2PJB7746EZ0Y8F6hoMvPQ/i
	JG/4Ym5JG3xBM2WTG3ESCB9AScRCVvL3G4olXTlhMneypy/sXe0qaZzKACSqTNqVp7OVRGi/6Ty
	qGw2IL+Cz2b9Fd5BhSy0OjuK+Fm75bzME1t96bKop7nXj2w3YAX03EhzraPwHRl7d/9fmXvWlOy
	I4JMOVFAQoDweyUC3Kxfkveq8nYYzSUcxZaizyv6JOMdrbcvgS3EaOLXMUhs1n3mSu+q9GKcAYN
	A78npbEfF4YZvhXZvpvLr24=
X-Received: by 2002:a05:6000:4b07:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4f00dbfc839mr55472722f8f.23.1798899058471;
        Sat, 02 Jan 2027 06:10:58 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm58827134f8f.2.2027.01.02.06.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:10:58 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sat, 2 Jan 2027 15:10:55 +0100
To: Chris Down <chris@chrisdown.name>
Cc: Jiri Olsa <olsajiri@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azkFb_InMGsvx-cL@krava>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
 <azFFY6JPXG5F35PT@chrisdown.name>
 <azPFIhbC8IyWC43v@krava>
 <azPsLquASVObKnHO@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azPsLquASVObKnHO@chrisdown.name>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5485310000E
X-Rspam-User:
X-Stat-Signature: 1yk9y11836w8pabj17usr5w1knhpanta
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798899060-504420
X-HE-Meta: U2FsdGVkX186pM/xmCoI/cR8d/kOUWMVZouSPBMuAIyFUgBvNcqz5Y4uzuCU056G9vskD+xfdmrsCmP15yHuK13IMDd19K6Df+lZjqqbBlfeAFdjdigQg4YhCk3mO8AkOPzK1rRPGL1A4gn36KnbiS+aCk/6lWyZWUlHqujn6vItE4QY/6MlPa28k+sIxW2U0ucr05WqBvk6iXKk2zqPdDU/wHW2hzFb+fJ03rOyKliVBiTiBRvXhXGhiGDA6et8GdK1pPTUXxKGsv2pT33UI+2lmG81OeDmy1h1W0ukHovuBd2OJH72mPTZBITuKQT3kAw0xPvfDwO9Do1jVEq6SxJcETzpAM8N0suU8JRSfHYKddMCMcpbLJDFOQDau+Fhap6PBWJRSzAjacJjx7Q2MmMP3WRbP6h+uO9bWnWmBXIQHVkCl+OwQn7kGM/xmPTqLGo4ec3tv1llLJ7g0TtpWSjz527gEUqk86GFhjv+bh3TAlpkymNvivmRHRJWS0y0kaQJGyP8P2EVsz+/7IArpuC/Jyci+cKtc2UaDD8BN01rbAM5P/pQ+CIVeEG6M1xKEc9RGbi25YIZ/KOspSVFPYUfTFyWSrVcqxRDMPn54MP6429bNjXdOiwcTTVcLloNLj41VUNTgS8cbqIWhKmzoB0DUmbTwI64U4/tCdzlGHe8YAqO03MaTk22nyj/PlmBvHclyU4Qw6GD1soHZbJPG2TM+uiC6mVfTenlTgqZqIFmoLqh2jqwMHUh+LulHncfwi4KHYk6wR8hjHO9f/T9SVU4Rn19LqjDzt7AtggrzJuP1btHr977MM+8cVacRRsZd8S5PI1j+d64p/kLVQCzgttbukCjYAt/9E7sGnVKfDLURRehMVFoUKaRIJRDWIKCl3AgxytTNN/LkxPepOOahZ/03G6jpFo2AlUwJ+vATI+n7oJ6N3RE4b4nJ3xsRhQrIDkwojfHtyFp8l/apFi
 G0AAbvFN
 /br2+9usr6QbG1Yvt3GUqIZDo6bvX//pPKlZ0074Hdy6Rz+8/rstUWpGwEXprhh2apKx0/wrs2y/IXMQ0UU8WwrCIkcUfhuGHNNfL0aqEjZ7I9mNbx5Iks/umk4m22CR+5Ce1lL+QntahyhHJvUNqUb2wSxedtn+fxGN6QHEpCYGwyc0DoGz7yOtZ0ygP51Mfvce5D/hVccBY29yIZEFrxfCjiZFTSNMjwXnevVqjidG35JjH+5YYkjNGKE7y5Dw/jmbO4Js0Oo3yEnWLoT502KUpCMztk44UP8ZK8xlKWDrIT+ZG+0naMrsyxzdv8WYz+RXfAg/5FMtgpC733AQ+HVUHWu+VJ+mYlcpfBM0W8Ic6fB1aWca29zG5bQPlBNE188Soxx5T43dFqt3mW9+EkzihdAqzAOMWjn1tjzNxxeg7FJqBwZTEvvdjG565VZyJTha+akrMzwCqvbZ0oFK/xXPZ8M/kw/ndLNgTgs8iJAgDUUs6n7jaOhJw3/7UJrtv6o+/C/LB6gzZD73UW40lJL+F0gJdz8ub+bN0EiwjeNHOP+Fi0IpZLx4lnBphgzOQV1cw2MY4mHk7JWO2xVJuyBJq918dA2OJRozESBHi9Z5uuxJDo+PK5AFDHIvTxXp9RN/Qz9pNW+5jLQJwibFvrxoquXiv05C6MpVXjWm3FjhubLPdIGiSb4l0y8b4qrE8f1kTx5lyeuIuOFAJWWGu2dwlFKF3sZ0jFfq7I8s2jwohMyD+7KtIST+QUn1zAKDdHT8f/j3u4TSozUjuyTCttWi+2t1yDyFWg5QNEzaOI5kpCSXngGH2+aRqPRmreowyVzd4sfRBHMJmsWsTJG3RTfD91hLGtXEK1xDFYMC6i1J5InrGIoaYrM0yTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 05:21:50PM +0000, Chris Down wrote:
> Hi Jiri,
> 
> Jiri Olsa writes:
> >data is written through the file before it's mapped, so the
> >process never has writable view of it, there's no rwx mapping
> >and no rw- to r-x change, so it works with PR_SET_MDWE
> 
> Thanks, this looks much better to me. A couple of suggestions:
> 
> - kernel_write() applies the target's RLIMIT_FSIZE, so if that's 0 (eg. in
>   sshd's sandbox) the process gets killed by SIGXFSZ. Setting i_size and
>   then filling the file with shmem_read_folio() avoids that.

right, I can reproduce that, fixed with shmem_read_folio

> - memfd_alloc_file() doesn't check vm.memfd_noexec, you can pass just
>   MFD_NOEXEC_SEAL instead, since one can still map that r-x.

ok, changed

> 
> >it can't touch existing mappings
> 
> Are you sure?
> 
> It looks like bpf_user_munmap() still can, at least, I don't see any reason
> why it couldn't.

right, I meant just the new kfunc.. bpf_user_munmap can unmap anything
and together with the new kfunc we could get new code mapped in place
of the old one

I guess we either somehow limit it to mappings created by the kfuncs
or remove it

> 
> >it uses memfd_alloc_file/memfd_add_seals, which so far only
> >memfd_luo uses, I'm not sure that's ok
> 
> I think so, but I've copied in Hugh and Baolin in case they or David would
> prefer something else.

thanks, the current version of the kfunc is below

jirka


---
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 90c114d9bbb4..67842f913a08 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -34,6 +34,10 @@
 #include <linux/mm.h>
 #include <linux/mman.h>
 #include <linux/limits.h>
+#include <linux/memfd.h>
+#include <linux/shmem_fs.h>
+#include <linux/highmem.h>
+#include <uapi/linux/memfd.h>
 
 #include "../../lib/kstrtox.h"
 
@@ -3894,6 +3898,91 @@ __bpf_kfunc unsigned long bpf_user_anon_mmap(unsigned long len, unsigned long pr
 	return vm_mmap(NULL, 0, len, prot, MAP_PRIVATE | MAP_ANONYMOUS, 0);
 }
 
+#define BPF_USER_DATA_SEALS	(F_SEAL_SEAL | F_SEAL_SHRINK | F_SEAL_GROW | \
+				 F_SEAL_WRITE | F_SEAL_EXEC)
+
+/*
+ * Fill the file through its page cache. We can't use kernel_write(), because
+ * it applies RLIMIT_FSIZE of the current task and sends it SIGXFSZ.
+ */
+static int bpf_user_data_fill(struct file *file, const void *data, u32 size)
+{
+	struct address_space *mapping = file->f_mapping;
+	struct folio *folio;
+	size_t offset, len;
+	u32 pos = 0;
+
+	i_size_write(file_inode(file), size);
+
+	while (pos < size) {
+		folio = shmem_read_folio(mapping, pos >> PAGE_SHIFT);
+		if (IS_ERR(folio))
+			return PTR_ERR(folio);
+
+		offset = offset_in_folio(folio, pos);
+		len = min_t(size_t, size - pos, folio_size(folio) - offset);
+
+		memcpy_to_folio(folio, offset, data + pos, len);
+		folio_mark_dirty(folio);
+		folio_put(folio);
+		pos += len;
+	}
+	return 0;
+}
+
+/**
+ * bpf_user_data_mmap() - Map a copy of data into the current process
+ * @data:     Data to map, in kernel space
+ * @data__sz: Size of the data
+ * @prot:     PROT_READ or PROT_READ | PROT_EXEC
+ *
+ * Copies the data to a sealed memfd file and maps it privately with
+ * vm_mmap(), so the mapping is never writable. No mmap(2) syscall is
+ * made, so seccomp filters do not apply to this mapping.
+ *
+ * Return: The address of the mapping on success, or an unsigned-long
+ * encoded negative error code.
+ */
+__bpf_kfunc unsigned long bpf_user_data_mmap(const void *data, u32 data__sz,
+					     unsigned long prot)
+{
+	unsigned long addr;
+	struct file *file;
+	int ret;
+
+	if (!bpf_user_mm_ok())
+		return -EPERM;
+	if (!data__sz)
+		return -EINVAL;
+	if (prot != PROT_READ && prot != (PROT_READ | PROT_EXEC))
+		return -EINVAL;
+
+	/*
+	 * MFD_NOEXEC_SEAL memfd is in line with vm.memfd_noexec sysctl
+	 * and can still be mapped as executable.
+	 */
+	file = memfd_alloc_file("bpf_user_data", MFD_NOEXEC_SEAL);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+
+	ret = bpf_user_data_fill(file, data, data__sz);
+	if (ret) {
+		addr = ret;
+		goto out;
+	}
+
+	ret = memfd_add_seals(file, BPF_USER_DATA_SEALS);
+	if (ret) {
+		addr = ret;
+		goto out;
+	}
+
+	addr = vm_mmap(file, 0, data__sz, prot, MAP_PRIVATE, 0);
+out:
+	fput(file);
+	return addr;
+}
+
 /**
  * bpf_user_munmap() - Unmap a range of addresses of the current process
  * @addr: Start of the range
@@ -5347,6 +5436,7 @@ static const struct btf_kfunc_id_set generic_kfunc_set = {
 BTF_KFUNCS_START(user_mem_btf_ids)
 BTF_ID_FLAGS(func, bpf_copy_to_user, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_anon_mmap, KF_SLEEPABLE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_user_data_mmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_munmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_KFUNCS_END(user_mem_btf_ids)
 

