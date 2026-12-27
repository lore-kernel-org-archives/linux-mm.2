Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1FD9606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 12:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF90X2u0
Received: by kanga.kvack.org (Postfix)
	id E609F6B05E2; Sun, 27 Dec 2026 07:25:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E11586B05E3; Sun, 27 Dec 2026 07:25:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D001A6B05E4; Sun, 27 Dec 2026 07:25:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A88DF6B05E2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 07:25:18 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1E0CC40453
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:25:18 +0000 (UTC)
X-FDA: 85589683116.27.38876D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id E9EB94000B
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:25:15 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oF90X2u0;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf01.hostedemail.com: domain of devnull+suz62063.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+suz62063.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798374316;
	b=lLAX1PMdDTAip4+s1XlfjfWPDlMBsFnCQsGcATV9AAcpSUvgzhj42YW8TabozzVUfBgMZm
	PtlCmZoC/vGEs9THM4gmQ4+tFczXbyX6IoR/82O+P2vMsDDR50QnRS1EaYL8T583wVSMqP
	uFg6WoxtsZ1MMMgVQtDt9JvM+0VwFIs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798374316;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=8fQHBV/TZL2Emz89jqgZOZ5j8J9HR7UOeF66ErpoVvc=;
	b=aG6yBAlc3tLu/NIWHuSPT1bUj6KHCIVfJ5r9x/tVBKrPVQb8b4qcwstCO+aVkD0Wra4o6Y
	8G4FU3HK02j3C2LqKPYjwnlSP80m3+oOnzWlL/7Qb5DIj11QD3/ioPE78FhRKNijB0F26o
	yycAbZk9rMw+UrJV0UXnNTEhl+FnmVI=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oF90X2u0;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf01.hostedemail.com: domain of devnull+suz62063.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+suz62063.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 237474050B
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:25:15 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798374315;
	b=QJpSzU24P6yAQzmzRvWV/XV+bd/9/Hwbi4+ICW+uKph5/dxXBB1DguGzF/7pW15B9eRO
	 MqQb7+1Xi975aJ5wfyaSuZivlHfkoCp7ZPSfBQJfkC9Ju9pP925ugd+yU5gUogdP5fesl
	 SvbTBrmI92/b+/lBvKvzaimCDvStrYqc0cSd5w0BSXqETrTZGtuIYPSM2dTPMUOwOWOzf
	 +Tp6aFcY8B+vp9r1QkHtX9ifWaI7qRZTAfGMTajlg2U/izLbLOKW9Ar5v5y03wAD/1t2x
	 qTpEZC0UK82LzW81S1KDKEoHtQvj1uew+Jo5LkphhBrBg147rmFTkrNjD4O2EnPOkwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798374315;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8fQHBV/TZL2Emz89jqgZOZ5j8J9HR7UOeF66ErpoVvc=;
	b=Qy5CUXIjsqrjCvSj/4CHv32XjYawF5IPygTy9EYSJffUbOmqW/o0StC1ia5uJoi3PpLC
	 CBM2+TZ1pAhVmyDyxhXOcAU6PXtlFk9AqF0MM2Fui7AKjakcN2F2ZXGvyku+ljdQ8XhXP
	 n6vPx392ywy8o2C2QoMEguMhDKOXPR4ScU+jC2QFFdKEViT30p3f2+c6xxZRvSmtrq65u
	 b/Vo/MDUMl9zhAh20n8HExh44/tFx7BprfwjBercNXKxo79kr2BUpNX+ONlpln401umq+
	 9uI9Q2P3OvmD73wKzx6GTkjwA1cC5tSE0iRQfSSmRzo567EfQq/7uPttLiGXRdkpYZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7FEFE1F000D9;
	Sun, 27 Dec 2026 12:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374315;
	bh=8fQHBV/TZL2Emz89jqgZOZ5j8J9HR7UOeF66ErpoVvc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oF90X2u08Jkvrb2zKoMtpuL/vPvvbHeQP2g5FHlPSYkv3uRMPn1QEPJDkI4mFHy+7
	 6j+i92t6BZwdDz6xDebyRWSqZWui2qYfa7EP/TtuyAnCSSKyb0AUsBdVXHbUaO6/PD
	 y8a+NVKO9z0/O+a0Qwpkq74kBwvBHpTx+sfQAZoPKD3U/dynTLBG0ihxZw35xe8LF1
	 7EkdMr4uBgMZ8ZUBlgqqvzus51Pf5U/F4tcCK10gCnJnqF3nK9KBCljgYp6DSN6HvV
	 ESfGHKyRgoIwbdKr4L2+90GfAHyJha0hTs/f/Qze1OksX3Lcd3xvLderAaCyndqr4r
	 RxLyGu0dnxMug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C46D5807E;
	Sun, 27 Dec 2026 12:25:14 +0000 (UTC)
From: Suchen Zhang via B4 Relay <devnull+suz62063.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 12:22:41 +0000
Subject: [PATCH v3] selftests/exec: report binfmt_script failures via exit
 status
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-binfmt-script-v3-1-2e07f5234586@gmail.com>
X-B4-Tracking: v=1; b=H4sIABADMWsC/x3MPQ6DMAxA4asgz7VEw08lrlJ1cBIHPDQgG6FKE
 XdvYPyG9woYq7DB1BRQPsRkzRXdo4GwUJ4ZJVaDa934dG5ELzl9d7Sgsu04pEi9jx2FVwu12ZS
 T/O7f+1PtyRi9Ug7LdbkI5/kHSKGwiHYAAAA=
X-Change-ID: 20261226-binfmt-script-5fda4bd3ac70
To: Kees Cook <kees@kernel.org>
Cc: linux-kselftest@vger.kernel.org, Shuah Khan <shuah@kernel.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798374160; l=2718;
 i=suz62063@gmail.com; s=binfmt202612; h=from:subject:message-id;
 bh=sZKYN/Qrfgk55baB/R2K9EB78fdLObHM3ENOnD/BIHc=;
 b=LRMGYnavkX27H5CX3pT2eVy0c52nzRZmiVGp/6Dr7GdbdLYtdw6hlGXOOtZGVRI3nS9BB8bXr
 3txsLMLZjo5BOis08YZUbVlu437FOPIQPQJtxfPRyotvibWPgNESFFc
X-Developer-Key: i=suz62063@gmail.com; a=ed25519;
 pk=ojdwYkZb/Z38pvHVQNMNOqrNwRS6tTkUt4G+TsKT8cM=
X-Endpoint-Received: by B4 Relay for suz62063@gmail.com/binfmt202612 with
 auth_id=2007
X-Original-From: Suchen Zhang <suz62063@gmail.com>
Reply-To: suz62063@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E9EB94000B
X-Rspamd-Server: rspam03
X-Stat-Signature: f3cpedykfdwmz6s7pucnjudgktywkwk7
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798374315-882868
X-HE-Meta: U2FsdGVkX19kiXBUJu9XPC2PDYMHr6zu6eg6qLOB7Nsc33+Waidy2ibJ/XrVRA5uIIhDo4Z9JM26zK7895g4XXhE5iWxgwk5Ll7Xt/mUCOlvUuzFDPEhe8+k9OXRUBbeK2JfH0hGA2Dtkp0+6o0Kdx6MwBsG6opiS2GtyJ5bzfkkL152DiRbZeEt6ti2Lhs0Am0eYahBz5Cx0gkwYwZX6TiIXbIsh+cL670bv6EWPq9fnH0I71Zya6jiOnkk3B+AOIFm8Ka8ojtHwzTjJ4A2OcvlN5Df7o1a1QkFN/nSMHAesruNZWfpVUbJOCmyqWozcpJfj3fx/Q7XTDxdmd287ZEJWKiyR82qprcqi3lelE24wh6i6weWN8qWb9mNYex1xuOZRd4HwN3CajGjEBLcfRkInWywQEESzoArXR/2hCGjV24iSmOHTWtFdKAqqk9VR/+W73/fvx03YzBFkwwgL8u3YVVW7YxWwiggAPiPqg7mT7FXSX1WqLMjhqMqiD1bRPhJLfla2FvpvGtu86PledC8xcUD958A0Wd5SrRBv1osuAu5chBqEQwACt7jH8TZFXPKe9mAi+y8lrcyeDR+2nnbC8Aj+N5gUFnUwpdFqXHAkFbECm46JTC2vAG0cWMN93hcAS/RgLauEFK38RZlwe08+7Ldgm0LWPnPd2Za3GYYkfHJibrsrnNjcKY9QRpiwPmqH8buNFrRWDv9DcWGrKn8OVUgQYLR+qU3YGujsFhtqPifNsj9skOh3Zuwh0kDunOOs32cv6kVScWxffA2cLZFZt3rBk11iyEynGUe3ZiteDzRhmaYqgjq0JQob9H8y8oiHGvRaTgxzPLcx3aftSI09yWcibiPo3aNHjsZU9oVDIQ+JT67kOtg6K3+gfU8hcBHu8nVxbo7MeHyLIeKTRuOEmPHwt+DFVOR/t0Nexaq4OBl0N4Unfwm+TDuPuTifBXC2DROp2aJmOEgPEW
 kXV5q4eF
 MDshWaJ/HtI6ofHN+DRD0FsMIlKpN6EpXhEKC3HYWSY6aEgR0DPQaRWUQrS/UgtwD0M0ov4TFZ4TfTm0uI+a+fvXWBZXD4GbHOJDFtxsXBZWMPgHk7GJJsDAkPd/XnY+XhHqdkE6x9OSTVy1HBnGnGjp2+Gjm5cy5fke6il9qkFN7tzXLzudeEN0Dsj1kE35oyX1KPQNO0S4JCiHdA+kCLMU1N+oL4ts++VDCFTJw/n9IYK8cFxZLU+YBsobE9+ic5IgCZeR+EB+OKWYVJhcvxG/G/WVxQPX4TazHcUeJc2pQ5O3fXBsaiOP53vuvWcj/jB2ajokOSpBWhUU/Nmky0BR2UykQ6fYl9UlLnSiA5S/OIVUWj04LT6YnW1FDR0DKX2GVhbU4V26/bTRhBvJVJXL/a7Fny9NwF/72StkobcxPCk+J5Jozp6aRPwTl6uIHiRTSJVMqCzP7eagBdbJt9tmgPLj/yRGnv5JvYAgdmGNELNQBoBJUxgwv1+ZWRo+/6hqVp9gSMlJpuVQRKKTQxVapqL8kzI4LxpeMKuhspWXw2gnHk2QfzrEp8m1PPRk9HhXZEdPNGq7IVbBam5xrm/6HOQ3hQbguPVQZv8fvHsmRhJmzWFKMB2kmVxxOQsiY2nNUWlYkIaz3/yLihZLhPw28vOYq47994da5U9B7le7JtHSkjUTDC0Ie82f0p79GZCWeUiLaM6atC5yBOAcYN2Hjg51usxIHYALAO0M0/vTnqo+MWwC+LMg8RpxQmSLA0tjiEF+05yPnQjavmCbDoksxKY66FV/4D0O+6nC0As6Qq+yeCijjZb5DdmJP6Q5+AZowSz6wgM9pH5YRRGKSiqHaOlvvwk0SRa91G5y5fSuJnnJo0/oVbqB1Kg4TThKwlQ9FdKgVyEVfGPK5Uus5ussfj69j5cD/WmgdyZVTIgPmmyBQPIIGuvh2bVN1CsO8QnA5HwmOxcfWJp1dNfwAlFHYFgjE
 keiu1gME
 Irq+T7MKRbJlFKXpHpYqYI5vEPsWzDAcxpeyGdibTJdMnkwM3llGmv62VskPvPPko2PbgnGTm7KY2cj15HuNY0dr8lBR58Fy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suchen Zhang <suz62063@gmail.com>

binfmt_script.py prints a TAP plan, per-case results and a "# Totals"
line, but it always exits with status 0. The kselftest runner decides
pass or fail from the exit status, so a failing case is reported as
"ok" for the whole binfmt_script.py test.

The failure counter is also assigned rather than incremented, so the
"# Totals" line reports at most one failure no matter how many cases
fail.

Increment fail_num on every failing case and exit with status 1 when
any case failed.

Fixes: 99f5819bee67 ("selftests/exec: binfmt_script: Add the overall result line according to TAP")
Signed-off-by: Suchen Zhang <suz62063@gmail.com>
---
Changes in v3:
- Fix email line wrapping that prevented v2 from applying.
- No code changes from v2.
- Ran binfmt_script.py on Alpine Linux 6.12.115-0-virt (x86_64):
  all 27 cases passed, exit status 0. With two simulated failures,
  the script reported two failures and exited with status 1.
- v2: https://lore.kernel.org/all/CA+DUw0x7e99E6G4qF4gM5dPRGNz0Ufm5Pnn+bdSp5nj9qjn6QA@mail.gmail.com/

- Assisted-by: OpenAI Codex (GPT-6, exact build unknown)
  Prepared the message and verified the patch.
---
 tools/testing/selftests/exec/binfmt_script.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/exec/binfmt_script.py b/tools/testing/selftests/exec/binfmt_script.py
index 2c575a2c0eab4124ba5d508bd7a132d7fc39d5e9..93e4e8b3f184edbba899d3bd959fa1a0f26b52b9 100755
--- a/tools/testing/selftests/exec/binfmt_script.py
+++ b/tools/testing/selftests/exec/binfmt_script.py
@@ -86,12 +86,12 @@ def test(name, size, good=True, leading="", root="./", target="/perl",
         else:
             print("not ok %d - binfmt_script %s succeeded when it should have failed"
                   % (test_num, name))
-            fail_num = 1
+            fail_num += 1
     else:
         if good:
             print("not ok %d - binfmt_script %s failed when it should have succeeded (rc:%d)"
                   % (test_num, name, proc.returncode))
-            fail_num = 1
+            fail_num += 1
         else:
             print("ok %d - binfmt_script %s (correctly failed bad exec)"
                   % (test_num, name))
@@ -177,3 +177,5 @@ print("# Totals: pass:%d fail:%d xfail:0 xpass:0 skip:0 error:0" % (pass_num, fa
 if test_num != tests:
     raise ValueError("fewer binfmt_script tests than expected! (ran %d, expected %d"
                      % (test_num, tests))
+
+raise SystemExit(1 if fail_num else 0)

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-binfmt-script-5fda4bd3ac70

Best regards,
-- 
Suchen Zhang <suz62063@gmail.com>



