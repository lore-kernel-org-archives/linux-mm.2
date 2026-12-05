Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8C79606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NInK5WxZ
Received: by kanga.kvack.org (Postfix)
	id 10ECE6B05B1; Sat,  5 Dec 2026 12:09:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BFA46B05B2; Sat,  5 Dec 2026 12:09:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F17986B05B3; Sat,  5 Dec 2026 12:09:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CB41C6B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:09:53 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A59C3805FC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:09:52 +0000 (UTC)
X-FDA: 85510566624.10.12EA0E3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id CB08E40004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:09:50 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NInK5WxZ;
	spf=pass (imf01.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796490591;
	b=ObajrRx9S8UvSttOMh9qMH93ewN8ZJmtjdR9/Aa504/OLMA8oLFSnQz/85jUcQYDK/InlF
	ektNgE35xj2mvJNaFMVm6xKMgUT4RiQryp2gYrSz5FVwyorWqUMIbgnT6q5/RZtnhJIcl5
	VsEazeIkLAgPppixTY/2l+QTUEJ6JWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796490591;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c/91TLgKE4x0sGksy1k+f+3iWvvX8cFeWqvxhQb8OX4=;
	b=Nuaqqm0L856yX6jvX8PjuumIgtEUKzcFkZuOZQyJHaWcFsOWN8NHMppTDqK4GB8qb6wi8f
	fY4VyXLKi2xumiJwTO0oNecDZlVfyXbqwMkVt02+YE5uYegzqES6UO9aG80Ah2rawSNiYG
	Gn6zt0O7xJe43B9Q2L+MOKzdTnVxAAM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NInK5WxZ;
	spf=pass (imf01.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39C1060108;
	Sat,  5 Dec 2026 17:09:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3721F0092B;
	Sat,  5 Dec 2026 17:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796490589;
	bh=c/91TLgKE4x0sGksy1k+f+3iWvvX8cFeWqvxhQb8OX4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NInK5WxZL1oG3nsXOAX7YFNeQshALfnrfT/dZei74eJWpA53pLwLvnY2gvSLf0NUV
	 p/qlrBh1ygnWchagIUm5opmwN4hYSeFXvDO7zkW1cv6gy4YHfi3J6EEWDqcFyoVpGg
	 R4XZgeG9TTVpbXJGVhYSfEbjPanZlvYy1yUfF5ss=
Date: Sat, 5 Dec 2026 09:09:49 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, Sashiko
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
Message-Id: <20261205090949.5bae6070d8a30e7da4617535@linux-foundation.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
	<20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: g1zos6ffntyk9c7amb7cz85afihwiyu1
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CB08E40004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796490590-156473
X-HE-Meta: U2FsdGVkX1+6513kd0EDqlNlfoRdw/RyAbvgUxB3O/Njc3vnDKx2IPvy+ErexlzcvcxS4X+0F/61A3wNc5XuAPleqDczPU/ycxx4O181jfZPVz5/p3290+uLIe/GwK2tXBCXEBBHMCi9fOgb4oXDJL16/T+X7+X4IyOaO2XgXkqWw1JnvU4v6VYNjmB8XYIkY9AOQVjEcQd1qC73/t9gmZsWX7qFt7ucH6xC3/iV9b/DqAewDRHqsrqP/zXUnwnxHS4ivq0UFOyTytBqcSfeMD/N43ZZlbbQCaZFs4hBeVp04cYnWTCjImJzlgBBrzD6PwvA1NgJQ4BTgb55RZH6tlMAPr8Q0fvPjeAYSRymJmTA9N0H63V75oUJSJFHyOkpBd8+pUxdvySDOdV3w3qeX1DcU8NuOU2VD0/4USH2j/XkMvla9Hcb6Z2noKwAjO5gDwIBIjzuvg1ZhrPsgNUjxZxL7c1stIv2cCC1EXZevXforoeBcsfhterB+4bjDVJsRAnJOSmX4KSImxIaIEz1ng7ZqVI/ObrhHHIDttBllxrlq5NlALAMinJ8Sl925S3GBjzCL93XSjnAqVpYaSWaZZEMNRPcStMz63kC8G/PY98B+fHE2mTPu3vT3RIAKzIPR2fSCMhyQQuPRWX+rj7YWUPwhw/DmC1syHtJ5YgBTu+/XqUW6MC6/djtuDt+4/HQbbnqk93e3VcBOG4pZjAW+I5KLIYDXG89gXyeFwpkF5e2hIyshH0iIVMYDOdOnRBux9OJfhL2eZOp7DP6dj6SykUsPxV0S2vG/6LylE3+CHdDWc1RvDBVRGSxNIJuY0/TlotctySIbBt6P6RN9j1vzAcI4Vsg2j0xuuZsrv4zyrIgLYIAS4F+GWuHyvHOKRHOE/0Dtpiijjh6HDr5j8zwTJvVFq1GN2v7TGNbGZHdT8z4Ok/GBRG8haztPsWwA21CNEtaf4FryXDZphk55ci
 gyVVyrlr
 8DUawc3gdoSegAXFzcgQjh6XJNt15jby9kPdyAWGLt5459zUigcp6odOgTNjhjTmGhPN2OmbnpISm3F4EmkvLOUsqlb9Ok08Y6fXfWjG0S+pb++GYDmz0OoUtFWC+t3SHdeXaFnQwZ0saOuYXsPs7XkpUR1TiDKKuQhiWCXAfmlNSTQFQv39Xp8r0bm55M68ToYtMVlSJUglCWPNmY0LXrHmO/H+kyJwK9Yyp6UATg4OZZe7NI8KfrtbVK3jwxEkuvCbttq4Ga0WWggPqs50sX1qZ8EOjjJyWf51Rtn5U8kArsdv1dARGaldOnJN5a2lrrnWSBw/lnTLg7C68I3WB6ScgB42yTuP+LugE7q/Cr7MZPoxZL14OzBt0KiIqNVWqIyodzgtNcxi9wbdwbrP7qocKJTDyQ4vaEjdLLuv7MfvFhFm5zWYqkhF9KAfDR+0rakQs8AIQ2oP5Tfq0oLfAVrv9a+2k41fhxmAByF384FD41dl5VkfjtIcfFxi0VHucvn81ezJYTX1e0i6s1/PWx30t+M/oY7XzTzmA8RwvZA1f5Bi8FilNflfokQMNmvOWR+wbuWpOltKdv13hRmuTjEDloU5bgEwwa5Zv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 19:15:24 +0200 "Mike Rapoport (Microsoft)" <rppt@kernel.org> wrote:

> uffd_test_ctx_init() returns on errors without unmapping the test areas
> it has already allocated, and userfaultfd_open() leaves the userfaultfd
> open when UFFDIO_API fails. uffd-unit-tests then skips the test and goes
> on to the next one in the same process, so everything allocated for the
> failed test stays around until the end of the run.
> 
> For hugetlb, the leaked areas keep their huge pages reserved, and the
> following hugetlb tests can fail to allocate their areas and get skipped
> with a misleading "memory allocation failed".
> 
> Unmap the areas allocated so far when uffd_test_ctx_init() fails and
> close the userfaultfd when userfaultfd_open() fails.

testbot hit a leak after fault-injecting an mmap failure.  How does
this -fix look?


From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm: release partial hugetlb area on allocation failure
Date: Sat, 05 Dec 2026 08:53:51 -0800

hugetlb_allocate_area() creates a memfd before mapping the test area.  If
the first mmap() fails, the memfd stays open.  If mapping a shared alias
fails, the first area also remains mapped.  An error allocating the source
area returns directly from uffd_test_ctx_init(), bypassing the cleanup
added by the preceding patch.  A skipped test can therefore leave huge
pages reserved for later tests.

Close the memfd on both failures, unmap the first area when its alias
fails, and enter err_unmap_src for source allocation errors.  Preserve the
original errno across cleanup.

Fault injection of the alias mmap() left one live mapping before this
change and none afterward.  The first mmap() failure and subsequent normal
cases were also checked.  The userfaultfd selftests passed 122/122 with
CONFIG_USERFAULTFD=y, CONFIG_HUGETLB_PAGE=y and CONFIG_HUGETLBFS=y. 
CONFIG_CPA_DEBUG was disabled in the test kernel.

Link: https://lore.kernel.org/r/20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 tools/testing/selftests/mm/uffd-common.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

--- a/tools/testing/selftests/mm/uffd-common.c~selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix
+++ a/tools/testing/selftests/mm/uffd-common.c
@@ -90,21 +90,29 @@ static int hugetlb_allocate_area(uffd_gl
 	void *area_alias = NULL;
 	char **alloc_area_alias;
 	int mem_fd = uffd_mem_fd_create(size * 2, true);
+	int ret;
 
 	*alloc_area = mmap(NULL, size, PROT_READ | PROT_WRITE,
 			   (gopts->map_shared ? MAP_SHARED : MAP_PRIVATE) |
 			   (is_src ? 0 : MAP_NORESERVE),
 			   mem_fd, offset);
 	if (*alloc_area == MAP_FAILED) {
+		ret = -errno;
 		*alloc_area = NULL;
-		return -errno;
+		close(mem_fd);
+		return ret;
 	}
 
 	if (gopts->map_shared) {
 		area_alias = mmap(NULL, size, PROT_READ | PROT_WRITE,
 				  MAP_SHARED, mem_fd, offset);
-		if (area_alias == MAP_FAILED)
-			return -errno;
+		if (area_alias == MAP_FAILED) {
+			ret = -errno;
+			munmap(*alloc_area, size);
+			*alloc_area = NULL;
+			close(mem_fd);
+			return ret;
+		}
 	}
 
 	if (is_src) {
@@ -341,7 +349,7 @@ int uffd_test_ctx_init(uffd_global_test_
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
-		return ret;
+		goto err_unmap_src;
 	}
 
 	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);
_


