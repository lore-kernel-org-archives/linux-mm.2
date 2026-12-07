Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37721606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D3JeJl4P
Received: by kanga.kvack.org (Postfix)
	id 428836B05D2; Mon,  7 Dec 2026 09:44:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D9466B05D3; Mon,  7 Dec 2026 09:44:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C8A26B05D4; Mon,  7 Dec 2026 09:44:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C84386B05D2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:44:09 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 50F771408F6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:44:09 +0000 (UTC)
X-FDA: 85517457018.14.1BEB93A
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0270420007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:44:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=D3JeJl4P;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf13.hostedemail.com: domain of shawnq1@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=shawnq1@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654647;
	b=VAuWE37T+hGuPo098qt6DMgjx1o1a1SDneUIIMJPv/eJ7nDGnH3lb02yTOIrqpVkCuX6k9
	MaHNe89WVLweSrkJK83+qP7Ls//ChaBgTDLFbLcwMe7XIZWyLMVlSggcyQlFZC8ee8XwPd
	GfY8nP1+renTvZUeaAUnu/cwzKMS2DM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=bafH0q33FD6l+1oxYsabLqnP2P7Q4ct3bjOxBZzWUiQ=;
	b=3f014+FqUz7EjPeNBpDP3phfVTn00QXHchktx9Vj79GZHSij4Um/CRkbWrdVSAPHgOIHA2
	bs8ih2iY7nzeRQd/PT2Q9JrahwIl2MFFZANE0J5iMWwCdRh1uJ31eJce9VM9Mm8nnUc/h4
	RmI+NXme2cqam1Xaa1Ngc1gOt2rpxQ4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=D3JeJl4P;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf13.hostedemail.com: domain of shawnq1@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=shawnq1@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ba
	fH0q33FD6l+1oxYsabLqnP2P7Q4ct3bjOxBZzWUiQ=; b=D3JeJl4PSD/HGqUKSt
	eLeZt3LE64NhY9u/2Vly403oSgZw4S8v8dvQyPlzjEl1AYxr0r9QfFqsodIxaJXt
	e4lqgYi9aejl/FePElD6W8RCaq7Ofyv+/RwjkHfOLuRVw2OF89OaM8o9KEkXEIGH
	4ROFrZ0NfbB+K3ynf7inAIr4M=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDX_yApxhZrTK8gNA--.34767S2;
	Mon, 07 Dec 2026 22:43:53 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: akpm@linux-foundation.org,
	rppt@kernel.org
Cc: peterx@redhat.com,
	linux-mm@kvack.org
Subject: [PATCH] mm/userfaultfd: wake copied pages after result copyout faults
Date: Mon,  7 Dec 2026 14:43:53 +0000
Message-Id: <20261207144353.4092886-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDX_yApxhZrTK8gNA--.34767S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryUWF1xCF4fZw18JrW3trb_yoW5Ar1xpr
	WUK3yavwn7tF15ta92qF48Xw1F9ana9r4UGr1kJFW0vay3Ar4jyw40yw15Kr4rArWkGryY
	yFWFyF97Xw1DuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8KsUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QkcKmsWxil0hQAA3t
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: i5mapifjx7rycww6khay3nzjkcyer64d
X-Rspamd-Queue-Id: 0270420007
X-HE-Tag: 1796654643-862074
X-HE-Meta: U2FsdGVkX1+zbXUThlfFNiJP/Z4N+Yny6rhTwBCMd7rIB1SfdK/UE5X/yUjnkc8JvI6uIM1qJepwdwXfIKS1kXLlS/FaDCfnnh0gJrPwce/UQ3RfxY/O8SytrC2UyM80G59uRrKBYRW1QAzGXvQ6TQdyaRAe/eDZe3Ko7KtTMYZ8iT2zchZyExAEK24lb7ckYn1BOuQ8M0V0vH+LpDKEipdxvWJ/Zg9IJa+FIQn4IskoJOUo5sR1UT6BZOH0W8rciVhY/dHecyUFdudDj2/UfItCaNFWD6DGVGXG3EEhdHzpUGQ2hAh0qZ3XHnZP7VOC4zaxb9ujjW1TLrNoGMxFJ7uTY9kFTlzJZz+YnEOM1kD7otnFFS/JhxOfb89PMR/75lEjQegRVrje3CsI/PNRJGccJrX3yQBkNdi0p4uEF1EDAck2tIl0oIC6cK3SR8DMGJLj25owJLEgF2zR2NeVTBryA648FN6O7gqXIk/JHMxohsHrlpbOHhfkOP25mOf1qpZcQ08pBHUUFRt/xEKnO6StcskB7/o87y9UcYe3+MElnpEjARBql9WlV1sF+QpXFPPAs5N83k96+LPY1tOn/wQ77mXdnTNupWnPI962ZSErpwunpUwwVbe2/j0zTMlBvojMZ6VH8wJpuy6ezzyuOyi906vO7UZucsGB+4L0oD7HXhn+yzhjgN6upHwRpB785lDd8dAsDS320aDTtr0ISGF2bZrIeSqPsSMkvjf5b0Fq0TeYYiiyDh1u154BWux+SbjqOyer1cY/eY2wUrfAdR3cq3izYnurVm0QN+jf6I6CC7bbk6nhm2WCxktf07RspWP53vDBUuSn3V4jcWCszGszpIfcFe0hDYwHZ79dvqEypcKLthuogYZFusvP1V2mIyLFkWvISb77vwfCsCzxin7XPVxGm6AcHJpthrmdDcuXCv2AFSvYgD0qpUib6zUczCYY+kswVjfLCtVZO93
 nzOiRtT2
 YkVS9VQEKTqprEiCxs2BEb8i5fK8lB25NaJjxZKHE5O6Rb7hGN+ZuQSGWr1y4DTGIUkcx7Ii/EHw6Zaxy4j1Hg8lWAYdMAw3V9rGOyaioLmFs850VXfpylrac7TOqWpQKG/4tv8eTfZAsGkSNcHggLJyRumoG8d0XxpV9iThe/pkg/3M+RLjRS/JLEt/yXGLsNfQig+8NEov8U+JlTF09AQDlrh3mUDG0hsYinnbql+wWpQTU5W+APT8ABfQNHYkWZMzMQyXjfoiFKW5BlTgtpwIlVu7Goz7/wncEwLV07LXOFf2hUZCHSp7hGb2ST+HonWnMzjuYys/1y57CrU6sRJRUS5WX/POY6zRyw96cNjHSRJPUZ0hzppMREG9GryVPll1pjX9JZ/1kNzBEcorjgNA5niU7rwAgFUKKvvjdlOkiUvhM4EK/dZYNPUh1OHjeHqlNUQ4AAhVOWeTpMGTF9gx835O3tCjhngezmN1TUcH9Vbv8+V4QyXYHz7zPw+1ERh/cIm6NkI+KrD+/lGIf02O7Y8oPYmksWe3uKhX6yEOuBw14350GBmzThQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

userfaultfd_copy() installs pages before writing the byte count to the final
copy field in struct uffdio_copy. If that put_user() fails, the function
returns -EFAULT before reaching the default wake_userfault() call. The pages
are visible in the destination, but a thread waiting for the missing-page
fault remains blocked unless userspace issues a separate wake.

When the copyout fails after a positive result, wake the installed range
unless UFFDIO_COPY_MODE_DONTWAKE was requested, then preserve the -EFAULT
return.

On two baseline QEMU boots, the faulting-result case returns -EFAULT, the page
is resident with the copied byte, and the worker remains blocked for 500 ms
until an explicit wake. With the patch, the same operation still returns
-EFAULT but the worker wakes immediately. The valid-result case wakes
immediately, while the DONTWAKE control remains blocked until explicitly
woken. The patched harness's positive-case assertion expects the missing wake
and therefore reports that condition as not observed.

The Gist contains the reproducer, initramfs builder, kernel configuration, and
baseline/patched console output.

HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
git tree:       e278a1c710c228a94d5da930ac0404597987c57e
source version: Linux 7.4.0-rc5
architecture:   x86-64
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           QEMU emulator version 6.2.0

Gist: https://gist.github.com/shaos26/4d97732b3b67da399648a2aa8db4bc98
PoC: https://gist.githubusercontent.com/shaos26/4d97732b3b67da399648a2aa8db4bc98/raw/3a588b315e986fd43bf58cfcd6754bc08cf4a827/poc.c
Console output: https://gist.githubusercontent.com/shaos26/4d97732b3b67da399648a2aa8db4bc98/raw/b65cf39da0f900f80c032c46fb010430db8ad7c4/console-output.txt
Kernel config: https://gist.githubusercontent.com/shaos26/4d97732b3b67da399648a2aa8db4bc98/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt

Thanks,
Shawn Shao

Fixes: 86039bd3b4e6 ("userfaultfd: add new syscall to provide memory externalization")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
mm/userfaultfd.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 65f7399e79b65..fbfa5efc194de 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -4140,8 +4140,15 @@ static int userfaultfd_copy(struct userfaultfd_ctx *ctx,
 	} else {
 		return -ESRCH;
 	}
-	if (unlikely(put_user(ret, &user_uffdio_copy->copy)))
+	if (unlikely(put_user(ret, &user_uffdio_copy->copy))) {
+		if (ret > 0 &&
+		    !(uffdio_copy.mode & UFFDIO_COPY_MODE_DONTWAKE)) {
+			range.start = uffdio_copy.dst;
+			range.len = ret;
+			wake_userfault(ctx, &range);
+		}
 		return -EFAULT;
+	}
 	if (ret < 0)
 		goto out;
 	VM_WARN_ON_ONCE(!ret);
-- 
2.34.1


