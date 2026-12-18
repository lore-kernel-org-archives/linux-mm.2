Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA243606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 14:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzYoRFaL
Received: by kanga.kvack.org (Postfix)
	id B08746B05B3; Fri, 18 Dec 2026 09:36:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE0576B05B4; Fri, 18 Dec 2026 09:36:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F5056B05B5; Fri, 18 Dec 2026 09:36:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 38F406B05B3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:36:44 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A52D7C07FE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:36:43 +0000 (UTC)
X-FDA: 85557355086.16.DAFA946
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0E713A0003
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:36:41 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nzYoRFaL;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797604602;
	b=dxBvIlvE8lc54q9B4ozPuPnV3h3NYgXojm93MirRTSvUTjkWot38ORbUwqm24ViDtwdW6A
	yL/5x/qN7kDHt+UGRUwe6RtAPndETaAoAa1SnD7Q0Lgmj/DJa274UK4KFQC0jDZrsBBgA+
	artLsaNwRuhWngXKOoYIcyap2KIu7Ao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797604602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rU5XiSiRi7DC7mgHrM3eYmdtw10N4vsScuatPNBTApk=;
	b=7KvtWpuL0O6O8pEfzptIO8JfVhfd8F/pyOFLjcpwTF4V1L8kkCehG5vl++1X454YwU6vtE
	DUU3RtWpfCAiu8nP5KKCwJRjD2ExAdTpXM1WjkivfmervVNV01apBDtClBx4bd8QtHUbuu
	AcLp8Ew19BepNlxFzT3vvH29bdRRptg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nzYoRFaL;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 418E7605C8;
	Fri, 18 Dec 2026 14:36:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12AA1F000DB;
	Fri, 18 Dec 2026 14:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604601;
	bh=rU5XiSiRi7DC7mgHrM3eYmdtw10N4vsScuatPNBTApk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nzYoRFaLRkHiuwnsOrs1FBWBESC0E9wRwsJDUVXVlahE/Fb1Mqxr50jKQCBf/nlNf
	 fw+qEHonusNuaU6iqNlUgbyIaS6lyOt+h5afMPPAhiNF1VgrK9r3lM0OXQNxlwxMTQ
	 u60+QHjzABufl43OJgUiEnDOFIB4xTNAUT35Sa3Rwfy5iqKyivbWfpNh2RHGEPPsG7
	 1ucu7YOI7P26iGLZgLCpLBQ0hqaxeoGOo3IlUqxZUL5krqFDl40odWN5I6ED3hO4YC
	 ntDYdSSWxivJXfh43iLCVG+pbB3Dj5jbTNzmbKOBv626n+hGbUMgZwJh65udjVskIL
	 oi2v9vDYMy3uA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Fri, 18 Dec 2026 06:36:33 -0800
Message-ID: <20261218143633.187953-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <abd1914a-afc8-4582-8c41-8d2dab62a396@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0E713A0003
X-Rspam-User:
X-Stat-Signature: smwore8ywp7bxmtqt3kpom55uk81c9ic
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797604601-650876
X-HE-Meta: U2FsdGVkX19/skqW9A7z03RKYnvNlp/wYEFmPso6YI7kNP/ahZvVTUeXb98d58a0pUAJOp+1u+fRD9ToJ0beUVrLoJN/yixpdGGOSjjxBQigQ6EFLHQ5kJYG2Y2Rz7IF4OyfFsDrVqTAqIeeCiI8vr6Sz2tkC2/mhbaN/SUqJmnUez8AUXS0Sa+STR9xfSrs9laIueE76s/N8M+TMxk6x6+AfKwktLSC/Q6n8NJUErFn3YpI09ELydvhQT6iFObvtvbHH/Luu2exJnlH4lEwArvWgbtrpdftjqF1CFtjNMbp0K2YcLpK2dBgiuGpnngm+t+dcCIlmCWrpwiZcDNkMDmRsqtVa0LfDesn266iV2dCrjVA1AyUhMn+w2NwsJ72haDeo7Vtz1XnpgItQI+vLEUQXkyiKVgT0dbwNTloC/S0o+73kCOjB692z/J0XS6d+GReBh9kJF9h108g7ZdiEgjU9EH9R1u75DvUqOqr47yIr+agKpU9kePw7Bhiv+RGGPt9wXYy2CNvgCA0Yq1W4ej441NFpTiVVzoiKJSvlREdAHoQyrG2J8dUYLuCxape8JTgeyqFjnyWbmBYiIuKNNgEqbC5kU/phFlVYIC6+4T3HnIbxDp4F+fOAjdWwRqZ2iuI1/4HasFewh+lKKeGoWybUIqae5swyqUuex0ViaqExjt43yS4Q5TQv1tBfDiQsbaNpRCKvX6DYt87MbKfwcV3HOSTgpKUeOhZgHwjH3MMSLT6u9NthWNL7x/taZFa/SgPHHgbCBndGYQeDiRh4UHJQnGMwjQTljBNISnzTPWcDTX0quyeGW3XjuGmJ2i1IOY5TUyge9cfHnl9UFNnizTzWBSM+J8TzsKJJa97T1aK3GPB2obUc1e1+pSkJqsihgTcPx6Lt5JlsOukn1GG9VomjHHgQskJMEDEvQJoq3IQ0HuAQWD3f3IbTrfvPOKjT5E+l0hWdfSJxa1RUbg
 Kybb4RKJ
 VaUJEOv4d7wb0DqXe3GUkt+nUvuDAz4ISu4n1DUjURBzBwzvq56JWZbVtx31aufsWZB08iI+e7Be+8Ubv+W550f73iCKwKgOQge5rQUm3maeyy36tksjnwzuCzBeiAv6PFN1Tip/mjpY4L+0aKi9Ph8Sl7Ob4EQMObjhhD7nvcrcdiyuGziGp/iOCIPJqWmoaIFpk75SGpJP8DtHerskqEH1rj7Phf+k3dqrNkkFPJnhIvUlWqRO6f5nNxe7AEGEjjN9owPmaxNrerQCyYG3Z6brTf/zZlH4sgmsTqZlZlMCD6Zps+vV2hY0FOY6S2z5GZ2XROJr/gqpdVxER9Uhc1VOG9/gFoJj3oDjOFjKw5eRacnlN1j2nh541+ZEWPr+Z4BHmpVz/QmmiUYJRJGdZpUczqCrmCweJXNaSzkomRhPpAu8JjLbWbo+a9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 16:49:48 +0800 Enze Li <lienze@kylinos.cn> wrote:

> On Thu, Dec 17 2026 at 6:54:57 AM -0800, SJ Park wrote:
> > On Thu, 17 Dec 2026 21:33:03 +0800 Enze Li <lienze@kylinos.cn> wrote:
> > 
> [...]
> > 
> > Thank you for clarifying, Enze.  But what I am suggesting is changing the drgn
> > error handlings.  E.g.,
> > 
> > '''
> > --- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> > +++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> > @@ -51,7 +51,7 @@ def main():
> >              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
> >          if err is not None:
> >              print('before-commit status dump failed: %s' % err)
> > -            exit(1)
> > +            exit(_damon_sysfs.ksft_skip)
> > 
> >          kdamonds.kdamonds[0].commit()
> > 
> > @@ -59,7 +59,7 @@ def main():
> >              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
> >          if err is not None:
> >              print('after-commit status dump failed: %s' % err)
> > -            exit(1)
> > +            exit(_damon_sysfs.ksft_skip)
> > 
> >          if before_commit_status != after_commit_status:
> >              print(f'before: {json.dumps(before_commit_status, indent=2)}')
> > '''
> > 
> [...]
> 
> You're right, I tried your approach and it behaves the same, with a
> small diff.  I'll use it in v2.

Sounds good, looking forward to.

> 
> Regarding sashiko's point about 'which' being unavailable on minimal
> systems, I'll fix that in a separate patch to keep this one focursed.

I'm not very sure what change you are thinking about.  But if you're gonna just
follow Sashiko's suggestion, I feel like that might be too much.  The current
'which' absence handling looks sufficient to me.  I'd rather concern systems
not having shutil.which().

Feel free to post a patch if you think it still makes sense, though.  We can
further discuss on the patch with the detail.


Thanks,
SJ

[...]

