Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 989AF606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 19:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiWSQRYy
Received: by kanga.kvack.org (Postfix)
	id 9CC586B05B5; Wed, 16 Dec 2026 14:13:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97CC26B05B7; Wed, 16 Dec 2026 14:13:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86BA26B05B8; Wed, 16 Dec 2026 14:13:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1F3A06B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:13:29 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9A3C2120B0E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:13:28 +0000 (UTC)
X-FDA: 85550794896.23.8F34789
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9C05920014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:13:26 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NiWSQRYy;
	spf=pass (imf13.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797448406;
	b=wpKgnjy//ocmcK0bRoKPLXjid5ayq3F+IXHicO7nEkqOrDtjOkXvyceiVO6AAZROgqw4nG
	io1K9qoHhRFBcpFlErpQ/qHE3hxRHMgmGAU+xQId2L/zVLsZ54W4mfNaiiqA8jpfTNUGxW
	efUDEmMugLeF4JG9nYnhsyTg3dccYi0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797448406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=O+d+3WGvFykzzJcL4mvMFbOMhw3z45sYuP+e0kP5j7s=;
	b=gLfwWyUAWTTJBzr+CkGxcO0chutV/3BLQqhmEp7ZwmgeMzJNMuBsuvulZNpFCBgjF5uid2
	9rBrS3Y6xC0OdHLb8vawRgrQDcyr5AdmGPeS4L927ZuRqndXAMGz5H8A4oadNI4yCI28XJ
	6WURPnrp8V/ljLrTgGO7LirlcSk1KAE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NiWSQRYy;
	spf=pass (imf13.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 62D7B40E05;
	Wed, 16 Dec 2026 19:13:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017D01F01565;
	Wed, 16 Dec 2026 19:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448405;
	bh=O+d+3WGvFykzzJcL4mvMFbOMhw3z45sYuP+e0kP5j7s=;
	h=Date:From:To:Cc:Subject;
	b=NiWSQRYyaL09IzQEaDrHAXN5Ls94GrihfBdUxHuLujwlikhS8cif3ZV2CZzMqJCGo
	 NK3rUIKG6PoNuZSpQeQK+OWLWPiDJW6A1mJvbnAmyv5JCpQeyjlQy4mfQxuRDBkrXS
	 HKmlyz1Z83/lJd5Xd8cBfJWVJBOq8qMfS+204TsXz+VZ6elb+5cXJjaTFDQiWL+fd9
	 gojqHNvnDvdvKlQpZoKvHAGKVxitkc2Gx3p9UAjynq1cV04kGNoy9LxFPAevBCFBqe
	 25ryaanbqEc7DIYn0mAcYlO3J5MRrMnaKMJVeCE3joHRfIu1LQdd36EvZps0ETX7po
	 dUsKpazX5H+cw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 88F18780043;
	Wed, 16 Dec 2026 14:13:24 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 14:13:24 -0500
X-ME-Sender: <xms:1OIiayCiD01THtt_4LyNXRmY14FeQJIBihgRuhLWGBaZCTFIUi8FkQ>
    <xme:1OIia3WbX-zX2-46xkHXVLDj61C-0Nnx3XhK_ErlGemw4hiIX6sAdckognnBRK9JS
    4M_3fy3ewTCTKbrkFpQJRZNaQoP-vnPxEumUqoVuJdIZhAJBJiEDi8>
X-ME-Proxy-Cause: dmFkZTF1ofUeTWkPREwbJkIgGjhtYU9NVZmobmZUzRMd9Rrw3Xrw8fW4PR3qTS9SoaqQ0F
    iN3z3XseNiu6hh5+kPcn0nYWq5BKLEyPiHJw2J4UWoAJN12NyO+BsYrtv2sr1b89HIKNnl
    wpGLXOrAA1llfIAoYrtQ/q9jVC1F2geuoAwaqLzNksdk/yXPdyudBizRHttH3+nzJCNWDI
    pvSDZr+a+pD69wObjR7RnC3oG0Bzek8j/Xxp5/sOhK44EkyEwFN89sCpWUYZvMxw0BUkk/
    S6Cpi4XnXxGebyCBATkYl5MTNnXhXHq31DIsz+lvD0krocWgBIdiIE67lkjpgG+X1J87Fg
    /AQFTzzo470omYYPgRUSEWnXQxx8B2f9LkLUOlKHpumAsa3cNrY+DJj1f+otilSwcY8v3P
    8ZvLuKwlC2c7AKMIAvgxl+fG+FseMFvxNtfzG95SkkW+kjFdA2qaxjdVvdWonNca8IoyTA
    JiJFJlYecousryjP8u35o/SeWt1cFBLmOVNXQwgDLF+SIlysES7idUFOe8bVooaXlW6upM
    Us8HM+pX7odTGVi0ab4E57IRGssGSvRaaQFgw3EqoY5jSXtckx62+j8fAYOIFDN4gfcAJC
    YhpdUDSfPlad1QiJhMdJXhmb4Hs8ZQqMRBm4beoOc74bcbClUNguCXe6AjLg
X-ME-Proxy: <xmx:1OIia_5YvolHCer1I2ade-k5-AvqCB7EDj41ezHmJ4MsKl65YC-JXg>
    <xmx:1OIia9DpJiNvkA-zEYnhqnsqhc3ZyO1WuemXbtA0dsjJBV21TRUcdA>
    <xmx:1OIia197-6KihDI_fagvnGetg8U4HcQb2cAP4BbWxXbKJpjr0jsvNA>
    <xmx:1OIiawFg6cWvUe_Sz1r9_5RQnl18Qah1vfyzZ00W5JbODYdo35w7QA>
    <xmx:1OIia_TnesyNSthHRaydxhxMN24s6QvCHPuIqbagy8CE0zW1PKLQfhX3>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2FEAAF6008E; Wed, 16 Dec 2026 14:13:24 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ASwDAVbeNHj7
Date: Wed, 16 Dec 2026 14:13:03 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <20261216185153.1391-1-mason@kernel.org>
Subject: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: qf6go1zb16h3krdnesfdkoahyk77e847
X-Rspam-User:
X-Rspamd-Queue-Id: 9C05920014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797448406-819772
X-HE-Meta: U2FsdGVkX1/2Eh1b+kaYrJXiEpRfpQVWUvcsMO5gt9QWJHQ1GGPVc7x/YQViT9gBM8KO0etndCyO+mFi++H4K1HnQhaWoldCJUyKY1BCdPqUESrnTCMnlvnl7FlB0CQ5BjxkrvYUwTw9zgWECtZ8msP3yR/RmBIuMyl/PnWjhn9uabL7Hh2s3VWIkPF/X2F+fZ36XfoYzRbrJ7BgDikeuvyztMpS8zPYdP6K7SHRRmgn3MGC90JOkKpmK0Gj+sn/lhPbeQazfTDTP6h6N6YWwh2Oqc0nJgGFvVHvzeOjkruORAX7BhWhYCfHs0fy3HIXz7u2XHxcenp/9tA9C8+GvyFh7q08mMEM2F1IvdyoXZTngoRMNh87I+hV4r43ClII5ba2t4HfhmuHfakri0d1ZIq0X21SS43e/98p6AZs8Yz7yQKo1498akgbd+oqbQO28KWiou8Yxo8HmVGq6WyUGani521qBCbqgARrmtMZTzYRYRUiUVed3nzA6AVMEUs4rr0HsEVkjgPq4YUmfPbYaZzh/junvorXbgK/VRDOFB1zKqcuOzwitvMgdkLzdGJ66CnCRYi/t2fAp7VmVR/9hvGg4ShV22Vk2vAbNUCkbnQhYf+i8ZplR1uugJLMYiDT9/LnoVvZjUIMl5nlGLuw+csqaVMn4BYprLWUNPYTqewfCZbsb+BA9fPFgY9FuJhHYSVt1QLixHVX1BUlo5FogJNdXVn2zSXd/dBcyfcnEsiWdTQCQXgL1Qok8InR78i32GytoQrkFkrxAKbnKtdywXCBWREtvL1mB9KWTlL3jxmP9MD82ea0o5b1aGOoOvnpVv7dwMotF09JtdaRHbRf++bJUv4C/fz8c6LMu5V3IzFtTnZuK5bUT1axheU0zjXVYvqKl/I8XBvfEuS+yumAHHn9f84sWXX2ndPUCXqjJUUCr+5Fm5qHcYeXRYRFstav+YR65V6g13hW5FezWk0
 rwcvXo6h
 TaZD0Xw4qb4g4STYss+78fSGl9aYJvd4QGS+rKtVOUyeGXdk9HROg0kZa/FsjeIyEYLIg4YCzGoIzuieDfVYCV6Qx4ltfJCv+EhBNXVpUOGVp9Z8XMzPd4qsIeSwuZsiLR/H//B306MCKCeIm+YUSYsYt5JfS+SSmWgO0touSRJ+VHmfYwBGYYjQnpJuw9CGFK37/gT9DH8IvmDpv6+vg1b2r1eNMUfj1lNwYT0R2xHRGuoSiuNdLVO5TRzsYZftSJe4uGXcQuvP2m3Sjq3aLRWHPP00q6h7UwtOG3RIVAXUfgc7aV81lBhAFv2F4BL6OQilRhRp9VEdRD2CS2huez/+VX40UHsl132M4P837F40kX62k5TmESRLc371vmyDRzEk0xP2Cu9ZvNiXDHCefgLdklKZIE55iAMY/VqcySyK8InaqFsfbgYX/wyqC5XOIKYUOUV4AnNbmTc/BMG8KO2VACIy/psR3nNsg+0lpjXN4qaEVbF12Px5lVukwjX3Fc4Om
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XFS writes data to the wrong offset or spins a CPU if a task is killed
while its direct write waits for the mmap_lock.

__get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
its initial wait for the lock. XFS retries a blocking write on -EAGAIN, and
if part of the buffer was already written, the retry may land the rest in the
wrong place (the original file offset).

The fix used here is to pass on the lock's own error. Today that's
always -EINTR, which GUP already returns elsewhere for a fatal signal.

Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
reports this -EINTR to fanotify, as it already does with GUP's others.

Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
Suggested-by: John Hubbard <jhubbard@nvidia.com>
Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/
Signed-off-by: Chris Mason <mason@kernel.org>
---
Thanks John, here's the v2 with your diff, retested this on v7.4-rc7.

Changes since v1:
- Use John's diff, which forwards the error instead of hardcoding
  -EINTR.  Matthew suggested the same, and David agreed.

v1: https://lore.kernel.org/all/20261214091555.2661-1-mason@kernel.org/

David wanted the other callers checked, and it looks like none of them
needs the -EAGAIN.  For example, KVM handles both errors the same way,
and io_uring now fails the request instead of queueing it again.

XFS used to only retry unaligned writes like this, but my 3779fe1637ab
added aligned ones in v7.4-rc6.  Christoph also wanted XFS to stop
overloading -EAGAIN.  I'm sending that separately, and this patch
doesn't depend on it.

Christian has applied the iomap patch:
https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

 mm/gup.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8d..76dcef484597f 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1678,8 +1678,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
 	 * lock must be released when this returns.
 	 */
 	if (!*locked) {
-		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+		ret = mmap_read_lock_killable(mm);
+		if (ret)
+			return ret;
 		must_unlock = true;
 		*locked = 1;
 	}
@@ -2012,8 +2013,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
 	 * lock must be released when this returns.
 	 */
 	if (!*locked) {
-		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+		ret = mmap_read_lock_killable(mm);
+		if (ret)
+			return ret;
 		must_unlock = true;
 		*locked = 1;
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

