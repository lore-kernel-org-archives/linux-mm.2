Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD6A6606A68A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzX2SiqM
Received: by kanga.kvack.org (Postfix)
	id AEA566B05B3; Wed, 16 Dec 2026 17:07:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9AFB6B05B5; Wed, 16 Dec 2026 17:07:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98ABF6B05BD; Wed, 16 Dec 2026 17:07:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 722956B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:07:55 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DBBD2C0128
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:07:54 +0000 (UTC)
X-FDA: 85551234468.13.96433F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id BC60780019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:07:52 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VzX2SiqM;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf02.hostedemail.com: domain of devnull+zzjas98.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+zzjas98.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797458872;
	b=PdANlCreDihTCsWPohlSdu/vgKEnDThQYXQkjRkQFSPhifRXeC5j4PWxpHGT/4gIy+pNxY
	sintonoFKOuKl9Ad/1a1OOXXhGmVM/fA3nVfl//yPe0BEk1DTBV/5Z1w3brem04xAIFhZX
	u+g6mAmnhPvog6cn1ZaTZfB02NDb9jA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458872;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=PpDplbJg1Z5fIv+oEd79fizPVGvHlzI9oNzX0wtLzpo=;
	b=sf9FSBhMzW1LgBmR7fpGIEqQNIxjVHLB3bkE+EhCY7L+BMfr1ZyFMZeHZaWSwcRzt2KhYY
	n9a6Dr+RwtdePX3xi2qjgWzjUcv2cUb3ke5bHvluLIJ37h09EVyF8z1dViy1MzZWryfQQP
	HRuyFgP3bB8fC968bR7oIRFBeKGHMeg=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VzX2SiqM;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf02.hostedemail.com: domain of devnull+zzjas98.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+zzjas98.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B99A1438BA;
	Wed, 16 Dec 2026 22:07:51 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797458871;
	b=3gbDI9gYO+gBUB6pEvBj5DLDYEtFcgUF48ibnmTreOUrf9nCR9qvJ3y9LuGUe+hnKiBs
	 e9zvvanv4RkM7QwEqqSVDZmRNN4S20l9ULqtCArBGAYTdq1cP/Sr4I809rQCZjeDTHuwi
	 rDvjWn3ylU+uvr0IHfr9hq+M9p8YZBjavY14MVUB5VeRgtEjaSMFKoDT2KbEc/ooWXpq8
	 w5bzqs7OPBrVhF0g82Df3BcAwuVEjXX0AfKVbnJMKPTLBvLNLc3iXGHkj5LJjbElHtPwJ
	 ZPweTM8V+HdMKWKobGH1nKwQ2LnEtVpMzgdIYfSnLK/+Rz0yia7bAdQokTvck0MlSBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797458871;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PpDplbJg1Z5fIv+oEd79fizPVGvHlzI9oNzX0wtLzpo=;
	b=yeP533MGRzkc9NTf7V4bpOWNvaU2lmjI4BYryh1aFi+FNTP/wjDZEQccNY8ZU2CQn42p
	 m9Y38wXOkIUvmP+o1CsFxqMeGcYf7pfOh+sc+pPu3d3MjIc2kyhV7xVuqmvIw6DYO6jI5
	 tRaNVnmTq2Bd10ff2jMgJY61FoeNj7NN1QL6qpXRFnBAXhsq3IalN2x4YxEpNalAmYKb9
	 e5w6SP6kfxD2XVPYTcC5n7r40eWyVQH6RqFTNEc52ejroLUnhPoQOe012k5AluKH+nkgr
	 XNGrCcdiKABFzLeGDXITktBjUryrid/JE2MJv8WO2EibcBqFTwfkSQEUeOm79Ail5jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A9541F01565;
	Wed, 16 Dec 2026 22:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458871;
	bh=PpDplbJg1Z5fIv+oEd79fizPVGvHlzI9oNzX0wtLzpo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VzX2SiqMpRidJO7+MIEb6SGPAatnCQCSRL/2O9AFv2MvxWYmesR6TyucWIccZvP+W
	 RYrYmNZHThspEv0MAkFwWIGtKP9diUPanlngLudA0oEwfHRO5HecH1lkUdtO7+a2OI
	 x4SZJc1fNX7xYJwoCpMuGL/4Le6rsSb64SRWo33j1j8UrWeYcKk1iCsVSF3AkNL7oh
	 43Ihe79/GYFwZNC3/l9hNzVTZd/3lyr3tT3U/SIXwTsLUU44HayDR8dERhxRLj5ulF
	 TVQGXdgppk8BdeX214Lo4ZO9ApKxdF9SW4z+54UC+xVDU1FT498eQuENx78SX14Xg9
	 V9a/9Uvvqnf/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C6AC54939;
	Wed, 16 Dec 2026 22:07:50 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:07:51 -0600
Subject: [PATCH] binfmt_flat: Zero the decompression buffer on MMU systems
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-kbug-l2907-v1-1-6a5b0fe7d0ec@gmail.com>
X-B4-Tracking: v=1; b=H4sIALYLI2sC/yXMQQ5AMBBA0avIrDVpR1LhKmLR1mAQpEUk4u6K5
 Vv8f0EgzxSgTC7wdHDgZY5QaQKuN3NHgptoQIlaodJitHsnJixkLrQtnNQGjaIMYrB6avn8ZlX
 9O+x2ILe9B7jvB3DWABBuAAAA
X-Change-ID: 20261216-kbug-l2907-6b9c06a2a1e3
To: Kees Cook <kees@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Greg Ungerer <gerg@linux-m68k.org>, Nicolas Pitre <nico@fluxnic.net>, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797458870; l=1982;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=BZ9r2iCX05zIxFb0gDihy+RtxIYqGP6fM2nP58KdQOk=;
 b=wuqtQKRDqsBF7jn5Jwucrqj3brG/SWAgSlsOwaQS3MaWCE/vW77a6maJ1ztupsByXWVQ7iuXS
 t3EY6RKkAGLCPMveNNSUkD1yLovJAdQ9efj3ypUpSfv6u1dkrKHZ7RC
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: BC60780019
X-Rspamd-Server: rspam03
X-Stat-Signature: w68ptahk3pwjjs6ziuzf7biapungqftf
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797458872-798481
X-HE-Meta: U2FsdGVkX19Gxkv8X4tu4uDymdgHSWZtaH41ayDE78oViF9R1btnaYQvOvXbAA6LTB0fdnC2bXWz5fuIfHjdz0NGkDlSZJszjk6HFYWZQsSPjOHISyOzHtOmUctsDocx8o8O+MGtfa7jnEkhDd+do0t3PlMo9GesJ42cftIaF0ybNkD1q4xdtPgO72yWoX5cQLFgoUhg2V3Ba9td9gQDdMdLseHBdgGxQRx0/xgFGziU0ZywEP82IwgkH6NXk1KLPE1TresFUp2xLD9a8NIUCsh/1jNJEc6KbwduWJ0OlZ93lx94GkSoqytbHotAqt/yQawLayxpan9XLs2O3pyLSzSKxjDGdjpgHCiCmbxtgDz+eCJn09f2quhbXR26nk7IEpgbXEnhNJl0u/rgENTF/XvWsGt9MYh12y8eSpEGLDxDDF9uxIH6eir98yzvyMrFzQa/vmShi/0Xh2nR6rNVIyuVlEfTQXU0x4bO6JLlU7GHuX4hBe7z4wsyocjcqJoJSKMr50iMwVF6yFFj2q7P+EqKXHLwwi4bwIhvm5pxL8p2eZFDyHKtaoUlBug7knQHepSK/pgSjv3/o3WO06mZI/VR2yb2hAvTzskjQltLfrbg0bDinQJbAR5wY9n3L/3IQxIU+kKyAVi534M2XAMw4U9A6s+isZkow2BZ5G/jRyFYWHMkyJ5xNP8Iit9MXxc7sT1SVZvcp3pfmS5tKXB8N8uYUdE9y+q0Kqz0IV1E+nLQfceGfwoc3TAqFXkfWFo7rxHMhQgw2IcFJmZy0kOvh/ZPmho1drbr4JjQjxmxnkdkLzZSxdID2Dmw3ym9DobM1z5kh/ieZRAK/Qw+SwHI+je1cSHKEXY7HDNYMMKMK8DTmrYsIf282mJ2uF5Y4FW+Ya6+5wr0OjtbycZg+yN598XrZSMX1uYVtxSvAWN73HRv5tCOGoFkr69kVXqBE62wAA8sBu8POGh/k3SqH+U
 JHQdusXr
 +vkdQRYvSs6QuZsHkonTSzCylX9qq0QMOPQYv7AtiPeZqKEM6mjVfA03+3PG0DD76WIagzGKWtBlJY9/3jFCNPFXcncgXW2wLaxgazM7UxYx1aXLHcqeh76NrshvPzLC+j44GxW3Z8OLYbmogI92iSxkK+0f9g61FRdkl8rzLh4UE+ob9dC8mNr2F/ltiHduZOPmcB/zO9yVA9Gtzgtfxu7TXksjBiOAT3mdizrSVWJ+xrRVpCnjQTCV26Sr8nedOQHvrkKdIA+jEpJt3SGYbUWvw8UD2QA912iEeqPet6VZlXU7wC+nqXWIVVFD+6/QvJCiUWd2EoiLwK3BMJ880dBBqCsOPFVuHtXORrG0iFpj4RfGtuCj+EzfDbaD1NRDav1oaeR9dw7qaXahoy3qfVnd7SrI6Q/qYYjGpGje8DacjEYjo2d7dQQ2+SX6Vfp7ZTls5txh8APL74drth/nW63u6DQOPG/ury5vYdpWnr5DEfN3Ch4IAFmc/pZCawu7qQtlnaQ7XMI8Ww/50KqqM+fD1HKEgh/fWW5EkGpmrwwDjhVLq8LED97ZInX+OcnB9svAnyzXXnAMgLLdB5ICUpY/B7CPpVePL2HkyPQyhNrqzaiyd/POZ7MP+v62te1GBfXGctk99Wp+nPOV/WcELiSUiVZwsReHLFMIedb8k1sdggUCkaM4KMyPdV0XnSlLVAmUv3qoTWl7RF4V+UWv3Bagfkdj+kxih7Fk/3johM9w/egjTUgPxBbYLVuOL4f5/HykTl/IQnmCUw181BwGawXqha44Tt0LykI7gOpeGK4/7mDsfl8f5uoDd7tR1yu6uCBL/im1bauZPDEePX1xuBWHvdaaXwG31+UKcCNXVk25vkdPI8xlypGD51Z5iANVCnu2G3OpOVgTKJRgf2yehfxe8xUfp8onu8o9CAnrU8AjinCHH0zJt7zSHmPwHujAyVLS06N+BFduB+cs/N9sWyKUsBJK1
 q+iHc6OW
 pQRn0xfiIvdV1TgXUqm25wAIg5Lml5t9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

On MMU systems load_flat_file() decompresses ZFLAT binaries into a
vmalloc() buffer and copies the full size given in the header to user
space. decompress_exec() does not fail when the stream ends early, so
the rest of the buffer, stale kernel memory, ends up in the text and
data of the new process.

Allocate the buffer with vzalloc() so that the missing part reads as
zeroes, as it does on NOMMU.

Found by a static analysis tool.

Fixes: 472f95f32d5a ("binfmt_flat: allow compressed flat binary format to work on MMU systems")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Not compiled: fs/binfmt_flat.o (does not build with allmodconfig on
  x86_64 even without the patch; it likely needs another architecture).
- checkpatch.pl --strict: no errors or warnings.
---
 fs/binfmt_flat.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/binfmt_flat.c b/fs/binfmt_flat.c
index b5b5ca1a44f7..99dade454c42 100644
--- a/fs/binfmt_flat.c
+++ b/fs/binfmt_flat.c
@@ -633,7 +633,7 @@ static int load_flat_file(struct linux_binprm *bprm,
 			 */
 			long unz_text_len = text_len - sizeof(struct flat_hdr);
 			long unz_len = unz_text_len + full_data;
-			char *unz_data = vmalloc(unz_len);
+			char *unz_data = vzalloc(unz_len);
 			if (!unz_data) {
 				result = -ENOMEM;
 			} else {
@@ -655,7 +655,7 @@ static int load_flat_file(struct linux_binprm *bprm,
 				result = decompress_exec(bprm, text_len, (char *) datapos,
 						 full_data, 0);
 #else
-				char *unz_data = vmalloc(full_data);
+				char *unz_data = vzalloc(full_data);
 				if (!unz_data) {
 					result = -ENOMEM;
 				} else {

---
base-commit: b36b990c50b1f581b9a7f35ae256f5542415fa69
change-id: 20261216-kbug-l2907-6b9c06a2a1e3

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>



