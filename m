Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64B6D606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 04:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw7DSZCH
Received: by kanga.kvack.org (Postfix)
	id 6A4BB6B05B0; Thu, 10 Dec 2026 23:47:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62E726B05B3; Thu, 10 Dec 2026 23:47:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F5EA6B05B4; Thu, 10 Dec 2026 23:47:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 28BFA6B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:47:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AE8D41A05DD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:47:26 +0000 (UTC)
X-FDA: 85530468492.26.A971A03
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id D247340005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:47:24 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bw7DSZCH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf01.hostedemail.com: domain of suz62063@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=suz62063@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796964444;
	b=R0boi1PQ492sjeRPG0Ygqk5JhMn/i4gnHuegti2yHA3/P80spd+ev0fWhxvUr+f2uXVlZ0
	AyI5m2vb+WjV+kxGxtm+DNlSl8gkGn6p0I1JV/5TrCqWRJlL50FAVtla58P55LKwkKQ1e0
	/L792Nmy9snmuEfBB3KXvqYFL5E9/uI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796964444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
	b=3NJKt3vpNZyET+vHT7u2tZq+OEu5Mrb7cYTYaAk6p6ZdA8TchQyelbhMzrv/uMjODZZoDg
	KMcCTAV3tkRvh5bUO+qcT9ebYKuY7EMsZuG01IFM8rSg5PFniGnAcH5aZzCnV7+npWJ7uC
	IIJ/goQ27EB8mPjW+sLpR9gmySa27rw=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bw7DSZCH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf01.hostedemail.com: domain of suz62063@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=suz62063@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55b2b09e44so88626766b.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:47:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964443; cv=none;
        d=google.com; s=arc-20260327;
        b=Kuw71pNropf0ZYAq5Ce6Nfuc3Uhm1/nPEligGSbhZnyLaXpoyYuf6TwUr5X36H4817
         l0yrdZ9rlzbmHuVnV1lGZ5AL/HTsVQR307/bolsdHIJaTa0udwERlyrjbTjYSDKOveyt
         UjIoSDIcirG3z/crHPHwy+EAd+r2L75riBMUirkk2LiNbcOq4CMXTJN+M2IYbUNfK8sx
         Tawr9SaBLZlc8H2NqLLqyMpEgCZdCGiYJuopjkUbFCI6XmQuNUCJqHe97SwSz0cQANlT
         SLyr4hNnskRgguOvFBB3lenCWhAkOtFZfEBCqWsvt4xB+5f/jJTA8TtgpmSgqINqxwZW
         wrLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        fh=1Dbg4yqAz6AQsAqMAxI+yKxzk+Baeueq2xi1wtM4Ibw=;
        b=idjnmVcJPRaAaX3dQXJ6kxNFpMnJFsszljTGrhZagiEbqeOfdelufWmJZzA36zNGZ1
         eEMPl5/GityHPPwQH0PlZVvM559Gw0i+J10gH5GZlknEBaaczCp44OfGiMs3Wi/0Lume
         c4z2K3FdSYBBP9PhDz5Z04LDFeplrJfY3AvlQlxJXmPITYY70b0kxUF+aBWDbSXN5Yy6
         B4yH8XO4+4LVdMgsB+oXsRQABiActmdl+TM/33PXdNBGg3j3KTwXjrcd2QfbYnuVmyQ2
         jCsjxBe8C9l2mATIUsQfgKDdfvK4C/tbfBkzKpjG+LtBPoAutuDQ5yBSs3Jg13PuL80q
         A33w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964443; x=1797569243; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        b=bw7DSZCH4ITIV3+rUtYdg1v1cqoOmlSmLdPpjUeO5SVBLklK4J2PgSgJeRBcZ+ixOU
         VCSDA9G59dKxp3mkCOuNFCG1tTRcsByg17OmWQnc9YEk7hjzaiA7mNau+olsTPEksAlX
         oSY4YTx5Ti+uL0m5RWA7fFngy6HV3FhsaZf3BYiZyKoNoWVsx5LoTRXbQktjBhKLnPA3
         g3jbnXbVqRqmUE4EOdxx9eUKMb81tDmuKqlf8zegURIaX6keEM5aQyl3NWPX6PzrEOYR
         QnSAmGHTwICIJmYe64K+RMUyOxXXrmrVzHKc6/HCfvbFDxrleCxdcBIz/794hdGI/tQf
         sk5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964443; x=1797569243;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgHDQmC58Zt5F3YGnezsUaOuDwUU7VN7w/UrbB3B8yw=;
        b=Pt6CtGRJXOs4MuxeJGldh9jeWd/TuRuZ39b0NFnUw/OAOzx17YEUL+kQsuyn1O6YPm
         Llx8Ph668j9otup9pwWZuvlLlMRYSmwJ2P1Yg7cbwlWdiNJxRS9N/Uu/nXmdPuBdEwIt
         PjBrVRtifQN0BsnHEPnVT7NbSu5cJ7ssLyh6JGP3V57WL0xSYImGchzE2PnWnRSQ23zf
         WtzbmRVGtSTU2HDRxk0wLS4L4iQMIGSJZM3QAwJKxORqZErzdad8K6pfQQRmIRls8Jp0
         A1XWPuulddPGMcLwoBil43cDIbXIM51AcJekmj8HJ7b6Mo1CM19Okerj9yWF9YUjTfE4
         AWsw==
X-Forwarded-Encrypted: i=1; AL+hErEGjNilrxH5TnbK9N6FSpsuuKjPBT+74sSHnsMOS2Nq+lFozD1MHvpGR6E5KCrmH6v1Yg/AeCHw3w==@kvack.org
X-Gm-Message-State: APuU4Z9iJ5hwhra4w4mgm/yknG/uyeUWg7RvpgHkRF4Q5dHss1lP2mpo
	fnfF+QvczA1Yb9DSwxtIuj6tWbvcskdKBbBTjR3WkYk6JsY0VLOKEoZ3chb7Du/ziU/xtzIAeNB
	oC7SFraZophy54JtVPclgi5ZBMn4VoDE=
X-Gm-Gg: AZFdTZdWAW92iYoOasuFRJgDHUCHSDm3F2wygXw/6g0u1MQpDe1VMT7EAo/8uY9wmU4
	+U4oicBH5RDiLFTlo3qZa1nmdO8Isj0Gdv7AJn1sYFiXV52/aORrMVKa5wglaBSOuSUSLTUdPK/
	KE3njcLPRCmnqSgjfu1/CJzTWNHC2qHoZNl2EzI//5KUaxkcio8LrSclzOdeD0eykFiQwLTvBIo
	up3oA1KrjyemOppgxxYB76vDSfmtLLQH8ub53q43tJ68GYQ068bmdonMFeI6KcoSn4ir3TSlHPS
	MnsDxKwSgTiPCwAYBt8MSHeWo01blmcZGU1onYdqjGalmjDvx2Rw6ZtWfC6AeZLHKx6SNkED1dx
	5iqvSHnwseBZdgVm+cn3h8Ey8bwCS/w7Z990=
X-Received: by 2002:a17:907:1c9f:b0:c55:90dd:4ab0 with SMTP id
 a640c23a62f3a-c55d0cc2d9emr77363366b.1.1796964443122; Thu, 10 Dec 2026
 20:47:23 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 20:47:22 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Suchen Zhang <suz62063@gmail.com>
Date: Thu, 10 Dec 2026 20:47:22 -0800
X-Gm-Features: Aa3M54oHwENjX58uQnw4eseSwD0OGT-rnVvWkd2KI-bzDCJKDuYYsUkhwTZXFwk
Message-ID: <CA+DUw0x7e99E6G4qF4gM5dPRGNz0Ufm5Pnn+bdSp5nj9qjn6QA@mail.gmail.com>
Subject: [PATCH v2] selftests/exec: report binfmt_script failures via exit status
To: Kees Cook <kees@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: dqfxuknxkx9xty6hi96rf9chfk471uph
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D247340005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796964444-533098
X-HE-Meta: U2FsdGVkX195RAUQFRY75sQuWa4UAzOWOBUtT7D/8BB03SMS+Tp2sBOL1oZykj42Tovi3QnDcl0tSmsst2kuGhClugo9fdg121Hqc6FrxUjLCiNFLdQDs2LnGS7Cl5pDIi3pA5IUANcmbmjG9pbMKX1GVo/Xp6Ebzdm1OpWtkqKAcSm8wA/97/qlPR2nzTAmZ9fu0HDrKmEs5WSk53lIWWRhpOdeo8hvOvYkMN4rmnvQfiteUwgyecJkNi8raxFb682/hfx+AxxX2kGYr5PjXq2nTeLZ9k3WLS27lsBhEU9TEj0BVs4apOQLGGfgsKw3UBMMeadDi9ffKKFzSZMDk99gKG1LcDCcih/sDAL5BzBvJe2nCjl1zk1Ui3hbSYdFohzzbRw0MkwrF1zua3Gs2HNUW2fL+g48f9MMxUpF0IArI53g6/M+n8I8sL4z8eDNX94HlcH+Nzu0l6MVDJbQBRpOi51h+6eLDjbo/jRE7G2Wp2bLISLK7D+sjZKvovWsxQQQvdqxR/bKIx6XHeCurWKnPHZ3cU5M3YbLfASWeq8LMggBl+48aLNQllAVMTE5/eyCzje21dE56V3HqFq/mMeZgMD0KScG6Ko5TcmNwUWO2Hjv/gZEMnTIE2zLhwZ63ajzfqCBW/eXyclDmJchSWzqvnAdOVV1VKQiOkSxLJTpEeb75bmnlXd9qHKZE5VagEfCFhEW0jgMOL/X8nIDcFYaPZhCJc42k+aJo4sgxvq9EqE383u4db0Xz3ZXh6M4UHO7ohnAOK+Eb7/bj1n/9EEOITyLsIWMVn5rw4l3qIyRcI/mbZUAd2lPpRiGZDcfVOslxFtShZvjmuunZjj0vNSdDYvKA+eMUFVPOM8xPcqPucFAlGM6/mlWwQmc/sY18qbxa7ar32GWp4Dre5ew+YHGeaSYiGMIKaAROaKYNjvD7uaJ4upCLgjPJsQZL5r5vsSOHNHcLX2GJ3FbJ+u
 JiHkf3q8
 zjXKtJRseS2Eaz+atT+VgROZTVYQjlvCkBHosPfBWpt/C7ytgBExovo8ZKWy3IRho7YnZyAddznXFJBseRCobPwCYndRc6+iYKdSeji6oCgPz0b0kjBB6mlWGeQ2C/jeGPyvsLfRTOFWhV6cUNoGaUZAFs/dsJJ9fs8fMDyheiZt6D3HIvtXdIs10tQKNSPH0N9HGxEw67COu47uEZrGq9xBYt6q+vLWooUDpN5rAsdaG87Fcz/DbHbEUiYBWRp9dD3y1AC+9OX1XKmPkKmd1KTKdm/Wx3DWLafavkb/G8CXQ4W7HC8fr54q/DnYmoY9BZvzmfayCC//7yEcrEvySOXEBSlPVTqUYPa1y3Kk9gInrNqcGtQ/RpRblZFVCE720KpZGh93pbD5wm4vdjWqwm3/kP3W7Gqcvb2HPvRhUKeiIBqilBRFQe+E+HrngsiKaSEPs9OXCVZWrr5D6Poi/zxk8hLDAVN6tt7rLgAiXWKpVk9ZNNLZr/0OOW9y4ZIIndFS/SyZHo5vengRf2X4gJvW+bxAbpS+W7Sx+LUMtTVn3o1K4w2qNp3gSA456gag1FB48CRF8JXyEvuBQF1ZvmGccwhZxWBlPwi70PGzqW+xc8PDgoKdzu0W44uyh9uujDbtyJWjW28pBMx6xqQMZxX2TJKi8yllmp2IPNp6+1rqA1nFZM+cWt547d4SCO731CQ/RcgXLk02ETnydLiY8eFyF1Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

binfmt_script.py prints a TAP plan, per-case results and a "# Totals"
line, but it always exits with status 0. The kselftest runner decides
pass or fail from the exit status, so a failing case is reported as
"ok" for the whole binfmt_script.py test.

The failure counter is also assigned rather than incremented, so the
"# Totals" line reports at most one failure no matter how many cases
fail.

Increment fail_num on every failing case and exit with status 1 when
any case failed.

Fixes: 99f5819bee67 ("selftests/exec: binfmt_script: Add the overall
result line according to TAP")

Signed-off-by: Suchen Zhang <suz62063@gmail.com>
---
 tools/testing/selftests/exec/binfmt_script.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/exec/binfmt_script.py
b/tools/testing/selftests/exec/binfmt_script.py
index 2c575a2..93e4e8b 100755
--- a/tools/testing/selftests/exec/binfmt_script.py
+++ b/tools/testing/selftests/exec/binfmt_script.py
@@ -86,12 +86,12 @@ def test(name, size, good=True, leading="",
root="./", target="/perl",
         else:
             print("not ok %d - binfmt_script %s succeeded when it
should have failed"
                   % (test_num, name))
-            fail_num = 1
+            fail_num += 1
     else:
         if good:
             print("not ok %d - binfmt_script %s failed when it should
have succeeded (rc:%d)"
                   % (test_num, name, proc.returncode))
-            fail_num = 1
+            fail_num += 1
         else:
             print("ok %d - binfmt_script %s (correctly failed bad exec)"
                   % (test_num, name))
@@ -177,3 +177,5 @@ print("# Totals: pass:%d fail:%d xfail:0 xpass:0
skip:0 error:0" % (pass_num, fa
 if test_num != tests:
     raise ValueError("fewer binfmt_script tests than expected! (ran
%d, expected %d"
                      % (test_num, tests))
+
+raise SystemExit(1 if fail_num else 0)
-- 
2.56.1.windows.2

