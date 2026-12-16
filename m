Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C943606A68C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AtfPzVTo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AKPXwg/8
Received: by kanga.kvack.org (Postfix)
	id 909116B0657; Wed, 16 Dec 2026 15:18:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B9A86B0659; Wed, 16 Dec 2026 15:18:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D2486B065A; Wed, 16 Dec 2026 15:18:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 539FB6B0657
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:18:18 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E1B0B80B3B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:18:17 +0000 (UTC)
X-FDA: 85550958234.19.E0388E1
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	by imf10.hostedemail.com (Postfix) with ESMTP id AAE39C0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:18:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=bacik.io header.s=fm1 header.b=AtfPzVTo;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="AKPXwg/8";
	dmarc=pass (policy=none) header.from=bacik.io;
	spf=pass (imf10.hostedemail.com: domain of josef@bacik.io designates 202.12.124.143 as permitted sender) smtp.mailfrom=josef@bacik.io
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797452295;
	b=3+m3bVuS3nWFQ0JXPKziZW01n3wkVFxfMNcDG2MvoI48IjzDXRTF1spPGv0Do/VkRtFNw/
	s2CfSosrBnfFCOD67pPcf575WvtJG6I5hlj2HWt+K+q9R3Iol4P0BGMRnMKgMzpGBJY6bw
	fBfYEMBOSFqMEQI6Unqfxw79SHzsGmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797452295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=PsCHNl6p1iFPgJujP4FAS5+UL4BRGDQyC/5C9FRM9UE=;
	b=rJeIDA7YZQ835oZVBpGFOL6oUI6aFXvo6F2N4AzbldfGFBVdTzaCu38Ts7j8y+IvS8R7hu
	VjjK9LGusblGLVaH39BIQudDdGYlEJQ8M4BX/12K61VYUZK4si1ZmNP7lle1b/vZCtH3tt
	FiY2ass+4vz9RLGdy1MbAnfyDQOKwPM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=bacik.io header.s=fm1 header.b=AtfPzVTo;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="AKPXwg/8";
	dmarc=pass (policy=none) header.from=bacik.io;
	spf=pass (imf10.hostedemail.com: domain of josef@bacik.io designates 202.12.124.143 as permitted sender) smtp.mailfrom=josef@bacik.io
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 088671300187
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:18:15 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452294; x=1797455894; bh=Ps
	CHNl6p1iFPgJujP4FAS5+UL4BRGDQyC/5C9FRM9UE=; b=AtfPzVTo5311U26MBw
	GgkaFNlneirtsLd3iWlRO2ZJSd9h1bj/0GyMvjf7MGaPvpknHK0zeFVeU/KRUK2j
	6nGGCiNcvkINhUjc91GxCv//ZszWDMNPsZ/9W4fbinekgR3vChL1UGYxtTRK8XQU
	M8j2PjIB5ouzNcISxq47CDA+u6D+4EZVuIZ8vM/+OnlnR4lAzM3KzL0VYOyq3u9O
	Zh6eL08zprLNLWO1I6Dxc3nt58RtEiP0kYO9edB2iu7zj+xOF1tsmN/WEyBjffzB
	T9xLimbuvVoCX/49mrmC7U3+EEr0knb8JVVx4gmjAoAyMU8fxv7cJeZSX3rVGXkf
	AAUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452294; x=1797455894; bh=PsCHNl6p1iFPgJujP4FAS5+UL4BR
	GDQyC/5C9FRM9UE=; b=AKPXwg/8CbzBKKSLVe4yQsf+W3zpBEhuRBOwdLhUOHAu
	0CQxRLWLFI4mL6CA7NqlclUX3SwiMU7oCMkzKuBvXLQJmVBfAeBG6bAj9pox4sjr
	cV1Sa+QX2YFNdI+SqoQFtOGXnCOC2VP5LATO40v0aiKpcxZLCocZFZgirBMM34/Z
	ZZmTgqGnJe6dhKvUekz/xW2d8NXOxwdLcnXmktMlqDlVARJGDpPT6RtDJwLezzFh
	lwyeVLNMw5Y5765kJRo7kLR7APfWQozmZWcGtuRU5yWFr3jtarllhM5BJADulgH1
	pdZZ245d+osRDdvh+4napAB9sYg5QaN3Fe5jYSEyuA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452294; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm1:rsa-sha256:U17gNXrFi1NtUqYIdNnZIRzkS8ToAy8IOXNLgKS/quBlCwq
	wS+TOrGd/pqSHGPDRu/TaA+BirahF2M9flUiHITrgU6aDv5VUcj2wCp0FnuVytj+
	XTqe5DFMxQILgkZKxRb2aK4r/8e7k4iBb8LgaRyBKzDslSZtTwd1inLh4F06Wun1
	SrAJjC5BE05PLYDaakj6t675bl+/lCl92Dt0p8doqswqNSKw4+J9DQzTR6JkE++8
	F22/8l+xgACz1pWpk3ECeDjNTyVPQiW+93EHLzYy0zlYGTE0GauTtMFK2TJO36Ev
	reJJCwFO3yDB+YUV1ptPoqyRDjuapfpuFIi1pdg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:651QeRkyJHQaLdE//8eWHXiWRuw1kCnHO+oN9HTL6mM=:rMK7lntAU4pgmU7NivkRl+TzHurXRfD3j3KF8fivq5A=;
X-ME-Sender: <xms:BvIia_2hVS6Af4tO2HXhbdgTap-L2SjV8jm2ICuVjo0E4P046Eugmw>
    <xme:BvIia44aykDJAxp9R5gk8wvUID376e886LlBuXZrgpBWtDJoJEwH-lZzBMUl0oLS_
    wY4XCd_VtTYCB_sSyQtol0qBUqHYmfaCWFVqOFDRBfo1TRZGla6Aq8>
X-ME-Proxy-Cause: dmFkZTExQOI8v/oa1Y+pRlz/xhpMPgx5h5v8Yk6Ca6QwJLCHcAcBsyDFTR/9xtc6h1r++i
    aGAnOy2dSa4KbRUHSZ13G3qLs2dvfd0Q4m5iOdVf+mLFgU75TMrn4QuR2nKIv2Cxs5zunj
    6NlRm5YctzutBOPyALwx4wjDb9MxEOgazv4OHrK//ogzY+C9j76fjnlqGlBhSQOJ3h4g7X
    2kcNXeOB6knltgkPR6N+gIt9Z7BfKdtBUgCreMNTtOnmu8xe/BU7MJyN10VQCCEfZTs9Oz
    e4bHaUwMoMxvOk7uq+qFoAfUeyMTR3x+he1fRXd9mlXfFVw6EpTsnJAARfITgC/vpQz8nf
    4sM1Z6RZ0ldd/IzqSs6hEaQk5HljC87yozRbA3KC1Pc/5liFxnXXB8FIYDOlTlU64b2GzD
    X2wtcEii1nvdI+q2UFfUDQC1OntBMfDCJPPfUhvTNL8RnBEvW3e8Sd9ex7V2OBLcyk45cQ
    ztMhItAEHQh+2oU83CGe1r4NTFJP9GBZNGPviAGfZ3wwP4i+iuQDPiTPm+sq7W69EWIuQm
    5OuVPrmHJOsaA3KnvivnsAzRNT147odW++WgjT/6DRSy0kjNYhp2F+6rmzBLR5aUNmZnoN
    3+1DMjhfstNueGHgF4Kzg03+qQAThcicnit3wEAXgtGl+EW4JFF+RxMePLRQ
X-ME-Proxy: <xmx:BvIia8PAPvnubPlggoFUkM7AMSSWSr38BTCb3ksQn0xFPdZveA9_FA>
    <xmx:BvIiazqzWt0JBsKOIksEq2Qk0msUIUg1Nq8h_Hzq3iP5JRjZNZjJvg>
    <xmx:BvIiaxdA0YnaMAc1KuzVdtsyqVm8A5CgRr8lhVVzCAmSSHRT01cJrQ>
    <xmx:BvIia5RTLge1VOPFQqD4tODfvrL-L0W6FywFCa7Vdbtn4dyjo8_NqA>
    <xmx:BvIia4S86fki9Vjr7kceKHV47F9liEzOo5xRHJr_LZvVLKCfcHmhpjQw>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 381B1B6006F; Wed, 16 Dec 2026 15:18:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AJST1b0Z9ldR
Date: Wed, 16 Dec 2026 15:17:53 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Andrew Morton" <akpm@linux-foundation.org>,
 "Michal Hocko" <mhocko@suse.com>
Cc: "David Rientjes" <rientjes@google.com>,
 "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
Subject: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: AAE39C0010
X-Stat-Signature: 5gy86y9rqiw9deryx1m5ujpsrhrdrtt6
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797452295-374825
X-HE-Meta: U2FsdGVkX1+ZrdLTZKwbu815YNBtEn1WEZFib+3VgmYtakHQ7aO05qHJojsyOngB5XCxWQGzQ0BuwATprquCi/5nBI9eJHLCzFkZey0wLTg3E9eWQZyrtrGe2BOAjI0+DoUGZ3UK0A/d7zKw+C38ynnChA0p0tGeYGXNrExAeF/jYg2fGFHDeiBcxT/nZffk7Pb/Pxv63+0DtwUIzQSMChGRD3VZDYFGtqu6ixYAzBN51msBzhOlxhpZI+uFeTh11hSyAJhGyy1Gnq7fj3poptx5LFKvxUBA00VyzuvKNFZaZZrWnfVTCalzealLOgg8nk15VhCj238J7saThSw1k0eTHmQPlPejdoDY3IFt47kA6dPEy5xddAYTpGTS7vJcjpXh8MQf+KPTwlRtc8qvNBYJ7sbaJ6ypWHW0kCq28/YbH4lHVPzRPWNq8vnpPrm/0Ua9Nyi8gIpjV9qA4ag8z7yRJiz+hRnjWc9OQdmGpl+R5aFXMiuNF1RaQcjUNrW/CNC5KbLzwlcJpMNFRCduwiT6S87D9G+DwiKEp3GgrQObHndrKAtjJFGIOwOuHUu+vHbQ6CzR/lqqcw7DjF3rRFgpgDZgAx1JzTr8DomERaXdV7Ih8tzpe8vZw9dSwRRVYHzFBCAvZHEedHaiRgDTgKnZz3EhIJdwlCdToGiCCQAJ/G3H6fQkR5ksg0Har2f8HxRe0gPt7af5Fv5JN7Eho211iW2yMfAImDB0lkrt+OJi+ZYzMRyQrSE+A9/8fBi5BRbSVn9igcizgieIIc9RNMI+FJBoS+1tzSIu8CFHAXM44kkmULsEgt/tuQ7wUpAlg3w92HjzSV3ZMONBJn6WM7NsDCX8U7OftPJAYDu6XY8YrrvY0D5rX3VUhw2ecP+yKbyAeCovZ1GjcdKuH6rq8Fs8Hts+HPy+njrjRBs9v/FzvnNntFrm70oYfcfkexuo8chCnPf4onQsSjXIZ5L
 ymGqe7EC
 KKtVdu2skygwsJUPaA8DNBrPCisbvrtCeR/co+w2bcbNlPyB8pJRlVA3ahGF6f+/cl60FvPnSiW1dUH0WGrjpxlJYSQlHfGt5WWmTtZlp0R7u09iPCLL+3JTSMaH7pMWLTdGDQvRVBg+BZAS6Z7YjE+BQ+nV1N0COn+yMWrYyIJp/Whb17aBenaDhlu/S9UChq4259jydW7SPV8xon+7Vz+u6rbvVdYG2qkL/I8GG4Ja5cQ1YUBynznBTqriYMsyPoRny1zADrWv6i6l0bFPywgg2BRQ33Oj074WWoALsGPk50/vsOzjzwjTshn6JBAXA2jL7JAwtAXZRQRwDpBSHGxwegYRE58NLQ61Q33i51Pd4wxGydwiClkQ3TJiMCKDyPB0lFvm6WRq4hpD0UjLmHjbOVijDxGnUaR+ymj89tuICHPxsqFdS3vouC/bJGedPkD3yoKBQ5fBlg8o/pCgrZP6NU6GiQITskyjcAXMo1bI9CvNScPtlTniGDGEo65aH+81cjfImFTEIjZ/7yRO0NIoYmG/V6aCS2eeooqtUqvC7XHB4lcHNC3ry72hHThBPp+QfjxMrkBDjZx2etUL5naf/EpcsWgC4nFub
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mark_victim tracepoint has the raw value of a kuid_t, which only
happens to be the uid in the initial user namespace.

Use from_kuid() instead, like the rest of the file.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 mm/oom_kill.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 5d48bd862c27b..55804b3aa2d2e 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -764,7 +764,7 @@ static void mark_oom_victim(struct task_struct *tsk)
 	thaw_process(tsk);
 	atomic_inc(&oom_victims);
 	cred = get_task_cred(tsk);
-	trace_mark_victim(tsk, cred->uid.val);
+	trace_mark_victim(tsk, from_kuid(&init_user_ns, cred->uid));
 	put_cred(cred);
 }
 
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-oom-trace-uid-f7d694a2038e

