Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D39B1606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 14:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMzaRMtD
Received: by kanga.kvack.org (Postfix)
	id DA7936B05B5; Tue, 29 Dec 2026 09:35:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D56DA6B05B6; Tue, 29 Dec 2026 09:35:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD41B6B05B7; Tue, 29 Dec 2026 09:35:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3F4696B05B5
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:35:25 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9BAF71209A0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:35:24 +0000 (UTC)
X-FDA: 85597268568.28.2369FF6
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf05.hostedemail.com (Postfix) with ESMTP id B1A1D10000E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:35:22 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OMzaRMtD;
	spf=pass (imf05.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=olsajiri@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798554922;
	b=0y56Fe6TatCNoDSrkIIhVS1H9TO7qMmJgQfwFmPsndzL1zrZLhIPbQaxZ0RYmFR/eR0Chq
	P8zSDykvbvn/SsnAnizgwFhMYxD5TNmR5QUAGdEImzP9b61C7cSmVOYMQ9R7Fz5/Odbvz0
	LryJ4ZntxpQs9ndHoYk3LRGlfkjyUuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798554922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RUra1P6ubzNNIHmmwFnYfJzGmsJVog+gwdAmR0i+RNo=;
	b=hRxObmSYBMiqSPf8WiVmmjnB+bcht/WzRejtSi8OtsTO58LmlHVb4mF9xN7Efd4DaoVlfj
	T7unNGwEiSMD5dgcC9or6BEQyHW2IzfIOaDBEtWo5PsBJs2PmW/pE1uBW5XKKMy/1LFO8P
	JIX6HG6HcNjQmIN819paXWQH9oOoVC4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OMzaRMtD;
	spf=pass (imf05.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=olsajiri@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f151f8c807so3462136f8f.3
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554921; x=1799159721; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RUra1P6ubzNNIHmmwFnYfJzGmsJVog+gwdAmR0i+RNo=;
        b=OMzaRMtDsWC8OM7T1+3XEY3rfkJ4NM772kKBL3+Q4cmqd1FxE4dVZ3a6qXqpsxaC7x
         XjNDDZvb9+Z8Yo3chjX2k81LaU4o3O77TyP19wgabVI4sNRD6lTyQbdpA3eQMDfi7YsG
         l4sAJnvqb2jlycepkc4z9pNL1dTwbXBWp/IU0V7DwVibHDAQToW2F/zVLC2Sg7nWrekw
         Q/3gEzaXhwMyukZy9ILd0JZN6pFXS6V0zS/cGawUsOmleFwGC5h98MKNrpcrNKhgN4Aq
         uuR8dusfJC3/J880PWADcSDHENMNO2a+4Rs5tDUsjxZbKHyd5IYNkbqMvMTGyEKf4fgj
         h0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554921; x=1799159721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RUra1P6ubzNNIHmmwFnYfJzGmsJVog+gwdAmR0i+RNo=;
        b=P5e408BdgyjJQSJtySMnmEMStbWHZWyZRYDRUv/7wzTp84Ee8f1CryruPjZneH7eSQ
         jmK/SQRIr2uc3a93zA3PvbYBatk9pLXIyn64IgB4gOHDd/VxtC9N22fNb8lccV5y8Azy
         VQd8yv/HeyNJjRjHCCXld3jQwyL7q8TBRyCeuBzA343glOQUtSbmjQbZLxg8frhOOt3D
         pb3XR2ppb7oizg6IGQalRvaJ/pCUzwuYDj7l+O/v3S7Mm96zI/vvLkZYQekQsC42pjaa
         /yHA2xjjzQDLE//50SttHnM/vH7ogZh+WmgcgUe9S1l7nG0AetIW3MBTGsmXDGC0egcv
         YJ2A==
X-Forwarded-Encrypted: i=1; AL+hErEw+K9vBbY1Ncsk4A3Bb/eVUCNJ37zeqG7KqYBtXBAOvC8hLJAoiLG0K+nwpxj2YlVRfB84P3Egzw==@kvack.org
X-Gm-Message-State: AB4q+uHnePQXASuXvrOVihxegF17GesRB0O+jW6HVHOehl7538rB2hwa
	iTK989et+miTJr0+HHWN6BEddLbPgKO8Puz8oPg48tyh3ycwyVsifXuN
X-Gm-Gg: AZFdTZdK12d3XWcsS14dPESI5Bm3nzS9acSCQRpXFTfdE2sTjYdSn+EIB620FwYOq+u
	nbHqoYDSpmy/IdidwN+mmn6D5APu8tkeYujq/P7DTf7I5FXtRKkFkdHrq8OY6MBfOgN8drU5xId
	7iD73NbW7cjV7QVxF/HsDoL27CkJ6aMPmxM/91lnot1UqnDzy6CNYn9EWKNAHIGzo+JLf6LOQbw
	wUoR5JW6MhwEmucu4dTLtLglt+4M0JBQLGXXDCGTgSPz87v5IoqbP2DqHfolLwFuzI/ITnHXUhF
	YkN851vkhCD4TVGjZ0ZNWuczFhEceWHjhex8A7MNJDxyYVPDi05KfVa8ZbkwDc4mxVeV8GqqKVm
	d5mOj2UU/08Dn0+cn5fZ7p6oKhNDFTiLSu29x4UNo6DX0a8aETYsjhIFeI/5mh5jRoRwBtdvyU0
	r/VoeS3ofowjYyuEaeQwEVnWQ84JyTnKRJOhQ5YNX9CSd6aRtzftXCsE9LLOn/d8jJOwgTqh72x
	12KF4dY9PNCmmucwqyxNcTp13KMdjJQwWJMG1KY5hXfSlN2hOrpdPdJjWFz/qFPS/QWIWJwlsR3
	46QqDWtl3o+QgBEW5Qv+8YjfwnmICQP/ExcPcJ7PbnC+XfDTyhEHyWbKI3zIEVB16g==
X-Received: by 2002:a5d:588d:0:b0:4ef:c756:a418 with SMTP id ffacd0b85a97d-4effe8ba4a6mr35979086f8f.19.1798554921059;
        Tue, 29 Dec 2026 06:35:21 -0800 (PST)
Received: from krava ([2a00:102a:507c:534c:d59f:218a:14dd:74c4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm58432367f8f.6.2026.12.29.06.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:35:20 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Tue, 29 Dec 2026 15:35:14 +0100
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
	adrian.ratiu@collabora.com
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azPFIhbC8IyWC43v@krava>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
 <azFFY6JPXG5F35PT@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azFFY6JPXG5F35PT@chrisdown.name>
X-Stat-Signature: 741hp3y8exse8jswdsio6mtb5g5uy5o1
X-Rspam-User:
X-Rspamd-Queue-Id: B1A1D10000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798554922-130506
X-HE-Meta: U2FsdGVkX1+pQeKMufgTpYX7FpB44RSR0qhhFHwcxUw5QMq/ucuSA6JDz+9VEr0boU2SveNIutY2E0CaIceLWfN9QDrz1AO838BX/FOyYd+FWpA7ujkccBFzSYlKnOmO7Ebra8SGAajqtaGlarHoEMwteCpmHXCDzHLUVZ5i1JgFmp268r/+6JFNkuv+p4G8Ue2NsfMt1NmhGalCqvCs48aj9U2I/BklCVcZlanK38Ke8hXKfdce5AEW3bdF0XnErPQRkOSZ2aeSh1ZRvqqloPSJPWslmRQDJV6UkpmksaTdkPQya0dXsszXCNIImrZx/Ic58wT7tOtYD+JCldoERSEBrcyVPBOiQJU2u3slQw0Opp0N6hrA5SF44LPRS6+l0jsv3v/9DTV7UxIv2hLz9yXwPvHax9nJt8FHniZGeQP4wGeL3oztrwc0kUIsX0rBEzQJMv6VGn8DvcyF7q0UIgBLN+Y1tsFef4nHsAqnyi4a46tsJmzfKq2UGwgkqsLOgx8Xr3uPHb7TdaFscTJhK56C+hv8Yf24VDKPZm89cuofgyb9tnV+J/1Jt6U0AD2P/D0PPs7BS/ManyzGqxvPRHo1bqe9fx4pvwsHSZlYPNGlRmVqjJxKVmwJzoAoevChKxhndj88kEXlp/4B2YR9mwYl0UlyELCrknkFrmWmjfODVokoB+hLsvVweLfII/YjWZD+nsRoaaPzzSyYaOWcWNxYVd8bg7WyVMjCwTJ3HBHE3VtaUA6gZjxTVlhKQaVu/pA5qGPxEVyS+LTqetZDDreD8Vp9z0TmwSx1/IOEF69bWOpUi28JfHigH6wlDcVwUOsTigb264JB9qAO+BR2vZf6GI68iMWM/IEjPW6nGSFU48HE8OFH8euYe/QNF2rfquAiCXYtwjF3kixnDYNp6wRJcCszYT5njkPdN83JYKIrcgA7Qg0yZDrByu66Yna+Ykl6T8RddtpCd2Erc6v
 1Rvam7Yc
 /ZWwz1S3TbJ+Lj8KI+iyPqniON+PDBoqoExu9gDQ1oz0SwJlwdC/0NRInFTVEnJnUv5w8kPDZyOUDCN5xNp2yCya/WNHdhN/ezMlR8rgcEbt5X3ytn9I7ZjaOS7bm09vMWoPGTyqRcSchxJ4uiM5iVKVlfTStwfO4XK93mnlHRgWdhh8dGQsPmqo/5bEJ/u3iRkqzaGnLt1Kd2r+THlh0Wf588Wk00y0rNo6eptj3RPfyH8sqk2Nl1PC5X/rfrq0ZupVZ+qi3akCy0l8COetIxs1bSbKyQsAwpGaNzPrbumoXPnwacy4RxalYoyuoj5JkRS/hH4YdcVzZ6479R0VaammvNFAbVBgV4lTYG9kfG9+D2MPM1lZXlLLAzgYCwE35WAnr7f9ji+CP4BXmkFVCRL1smC98pjrr+v6gyg8YlADQSuGy5ekLg2A7P7pfRLi120OhVup3pVYqYvoIeyIknMx6qWQQMtGMorBtSpRl9AbSCiTv8U/R9pJzK7Dfi+4AImRKT4o2x6ZnM0rW8RKcrXgvBiKn0ZB9j/ND9UpuB4/wdE2AZrHiLIPPBR/sllisqcGxjoYsM7jY5/CIEfsCb2c2AeETa8oQOFhYO5CBjIlnFlC5VPfAxBlB85EBnB33feAy+a5pilsXoTE/NhXdm10lQVecUGrjZLPS9rJmeNMZoi7BzaHKtvTyDCkJE2xO8+Ld2BY2MNr5Nx/KuEoVwYy9sTNOA/p5piC7YzlJlQtKznZTCIxckiAJthXZ+4suOX7WFiXIkHVVFlM1HqfEdE35hf8BNNxXs+T+CnY6A6LxXrF59ZrdKnhz+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 05:05:39PM +0000, Chris Down wrote:
> Hi Jiri,
> 
> Jiri Olsa writes:
> >could we add mprotect kfunc instead? both mmap and mprotect kfuncs
> >would reject PROT_WRITE and PROT_EXEC used together, bpf program
> >would map the page rw-, fill it and then change it to r-x
> 
> Hmm, if it takes any address then anyone can still fritter about with
> .text.
> 
> You could of course limit it to its own mappings like in your RFC, but
> changing them to r-x will fail if the process uses PR_SET_MDWE (eg.
> systemd's MemoryDenyWriteExecute=), whereas mapping them r-x from the start
> is fine.
> 
> >in both cases it's the same privileged user who decides what gets
> >executed, it either puts the bytes in the sealed file or loads the
> >program that writes them, I'm not sure what the file gives us on
> >top of that
> 
> I'm not too prescriptive on the exact interface, but for sure the code
> should be complete before it's mapped :-)

could we add kfunc which takes the data and maps read-only or
executable copy of it into the current process in one step:

  - data is copied to a new memfd file
  - file is sealed, so its content can't be changed
  - file is mapped privately with vm_mmap()

data is written through the file before it's mapped, so the
process never has writable view of it, there's no rwx mapping
and no rw- to r-x change, so it works with PR_SET_MDWE

it can't touch existing mappings

it uses memfd_alloc_file/memfd_add_seals, which so far only
memfd_luo uses, I'm not sure that's ok

wdyt?

thanks,
jirka


---
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 90c114d9bbb4..b07d5ac7f96f 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -34,6 +34,8 @@
 #include <linux/mm.h>
 #include <linux/mman.h>
 #include <linux/limits.h>
+#include <linux/memfd.h>
+#include <uapi/linux/memfd.h>
 
 #include "../../lib/kstrtox.h"
 
@@ -3894,6 +3896,46 @@ __bpf_kfunc unsigned long bpf_user_anon_mmap(unsigned long len, unsigned long pr
 	return vm_mmap(NULL, 0, len, prot, MAP_PRIVATE | MAP_ANONYMOUS, 0);
 }
 
+#define BPF_USER_DATA_SEALS	(F_SEAL_SEAL | F_SEAL_SHRINK | F_SEAL_GROW | \
+				 F_SEAL_WRITE | F_SEAL_EXEC)
+
+__bpf_kfunc unsigned long bpf_user_data_mmap(const void *data, u32 data__sz,
+					     unsigned long prot)
+{
+	unsigned long addr;
+	struct file *file;
+	loff_t pos = 0;
+	ssize_t ret;
+
+	if (!bpf_user_mm_ok())
+		return -EPERM;
+	if (!data__sz)
+		return -EINVAL;
+	if (prot != PROT_READ && prot != (PROT_READ | PROT_EXEC))
+		return -EINVAL;
+
+	file = memfd_alloc_file("bpf_user_data", MFD_ALLOW_SEALING | MFD_EXEC);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+
+	ret = kernel_write(file, data, data__sz, &pos);
+	if (ret != data__sz) {
+		addr = ret < 0 ? ret : -ENOSPC;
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
@@ -5347,6 +5389,7 @@ static const struct btf_kfunc_id_set generic_kfunc_set = {
 BTF_KFUNCS_START(user_mem_btf_ids)
 BTF_ID_FLAGS(func, bpf_copy_to_user, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_anon_mmap, KF_SLEEPABLE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_user_data_mmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_munmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_KFUNCS_END(user_mem_btf_ids)
 

