Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74195606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 19:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJUG+5eb
Received: by kanga.kvack.org (Postfix)
	id 65B246B05CA; Sun,  6 Dec 2026 14:09:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60C9D6B05CB; Sun,  6 Dec 2026 14:09:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 524DF6B05CC; Sun,  6 Dec 2026 14:09:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E444E6B05CA
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:09:21 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4AF21A8462
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:09:21 +0000 (UTC)
X-FDA: 85514496522.07.DCC3BFD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 928FC20004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:09:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IJUG+5eb;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796584159;
	b=cPNyXrJaGAv7/ktxxNoqTLNBTaMdToiY+WxKDfDUovjhIZO3Dyq+Xw0Fg5O0EQF13K3mKX
	+xEd3a4QljC0TkhlHnf1/0gTqi4uv9tjBHqKDw3JVdmO8tLO7G9IalkbWY9TMFbNt3zqAu
	Aiqa1dVfnuLHrPX0mUPdSoX1yKXlSNk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796584159;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A4JRjSHldAXNrjlVOSeTF2ndylWBCROPFBEYvtakEC0=;
	b=V5nsNDbJd/4uJ19gmb4Ev8vj+MumqjC9dlTxwOQWFtp6gOZqRQ0hx4V6bcyGdanaw3JzQH
	/3NtHNnflTNIxc2sWSIVICk5D2e6By7LrNK88ytEsLpOmEL48o2k3UFGR/4oYDu19/Xe2A
	TQrCRvhqbphpnURDt3XSo37Z5Nsq3Aw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IJUG+5eb;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8A2543765;
	Sun,  6 Dec 2026 19:09:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5081F0092B;
	Sun,  6 Dec 2026 19:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584158;
	bh=A4JRjSHldAXNrjlVOSeTF2ndylWBCROPFBEYvtakEC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJUG+5ebLUvq2bqk741/ZGyWClRyNM7gImMKn9fENi4ruADLjB5mpYraALXi74aqz
	 vKpRLtkg1jXcXGJQKb0cSEFNscjXXRmhZGfbK+1FohqVA2Ib5CcG8zqeac8w1SHpBV
	 CntGyVJNdYEJNW5xvdvCFHVKHqG1qwmoBCv3p5ky6t0/l36nT46bTDpqU8e0XaXr2w
	 l6wJBM2gtWjSA18xtuEjt5Xd0nHvWjy5HpwIs9ER/Mq6letIRpEiEPRS1XPnJ/DpWP
	 MVUaje8Y6GU8ondK/BFu5dPRnqUkDz7NihDybGER0v4+7o8IilUZPM4wEdJaYoRbTy
	 hMsdp1sQnDIDQ==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Enze Li <lienze@kylinos.cn>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Sun,  6 Dec 2026 11:09:11 -0800
Message-ID: <20261206190911.88169-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206190025.87138-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 928FC20004
X-Rspamd-Server: rspam03
X-Stat-Signature: 9dytasowpfoaa68egkbacm5pna16itgt
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796584159-520553
X-HE-Meta: U2FsdGVkX1+hwJ+P42uecGaGBOKfa4CeOTZoUYDxf+uvrflxuay5GeQpFXUFBd4rO3l8VZGkOWViZkitDrllggOMcZePCP+SUZmWgo8Z24DXfPSd3DX+Hqz4Q9W4pRJQc8GTErFpobHTQNByFm3VoO7/kR04QL3ndr1u/BonieZDYc+rd6Obz3kpSHdJkOSR96pqYslDwr6CbVGChvcJdYVh1ZzebF9+TJiJJ5ER/p599DMK0v91aTQi73Ioenyn9Z7vqUqnqIwxOhEYPqRXmA2my8pNEzqG9nsbnunT4Js4FJAkJFv6wwLNUv8yQBSr/CQuRoHd5ijODqy6bJEL7bbE86R5JgjXAG6K+B1gadGguMkJ35VuicRo8zRLWhx0+dyZO7beOft0hJlIteKzwVxxwEFghpfX5oAXZI2xp3q7X+RCqQ1r1CInj/iqVRiALNPNnS5UuXZIc3ghJM8omupr1ujbJfHm61rj0aPJggRypMIXp1Tm4X8emz6jBGClywEqQJNiXay775qF//RSQWvdK4OnjPYMv9VDIWcA4uQbHEN41ybBdJ1uQ7aBlpL0moQHb+wUaGNwqxAdAnRSIZ5LC9IpN15CzqKMJ3Nzths+POko6+Nevrf50EvO+97/VNLMWrDiq8Xlx+X7O0nct9S3ueqz3JWwuwhySf0I6ES0ReNoc96n13I5YAzFVuyySkEARZEuPVuQa9gRemRDipgo0MjdXr869tOcXMiDMbrxo/LoFzzW7uWc0DzJmru7IqIEC9xYSA6dUxDemPKMqg2BdbEM6rQ5HZJ0Y22gYJHf2O7YzJC2XckoIlhOiPEonvjPbdwl1jbQuRCAQIpB/0McEveb/t93q9/ji02XJbvhry6sUPjWfJeFsEmCHjzyLVDkbXe2moYJ+ObxSYI2iikUMTACOaQQ+chpHtwcK9EQMUf5e/bqVjuwBGZdRmnQIFnBINSNaiOd9z5yZow
 F9wIwRSS
 o2npbRj3cYorSvpFvZlaxzkzQNWXxj/3XlN/V7CTVU4C8NVgkbv4LR4HdloOvRpNk3tEWAX2biYwJWXipPF1yuPGQmlr4mtrUGAnNhz0gJdL2r4Gpaz2UdqGl25T3Tu6MQCjA+v+kJrLGwuBPU+THZUmofxdMkW6zJ+jf9AFXjgt3Fe2JCqc2D6aGghp7+v6RrzHdoTkreZN2CgeizGER37mWeWM2CCtcbwuZaPHa9QcPwIqLEUe16eNgCIa/FOLiRKnMt/Lrd1Fh98xqd4tfXvz2aM9dmNUi/KM4RL52GQxjq0mASPD8A81k9oL7Qm7ahJ4yWQXM+OOH6Q7HYapsOarmBZBnttPOT0sfMIptQcv/uXubPd8czbvjT1Tkmbv0mS6hKYIHQ6fVVfhM2XUB5Pj2RFxiVr4D8m4GLpAir+BXdKM/gRtQr8UHbcnYQxmUSWgJAQXRDDIelC3eZ1yrOlxUw8jajY0oMaY9OS9hD5k47OZtntu5uRIUDhPVYWPFD6S2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun,  6 Dec 2026 11:00:24 -0800 SJ Park <sj@kernel.org> wrote:

> Hello Enze,
> 
> On Sun,  6 Dec 2026 17:52:26 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
> > If access_memory exits before the first update_schemes_stats(), the
> > schemes' stats stay None and reading nr_tried at the end crashes with:
> > 
> >     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> > 
> > Check for that and fail with the child's return code instead.
> 
> It doesn't mean DAMON's functionality is broken.  Let's skip instead.
> 
> > 
> > Signed-off-by: Enze Li <lienze@kylinos.cn>

Also, because this is fixing a crash, I think this may deserve Fixes: and Cc:
stable@.


Thanks,
SJ

> > ---
> >  tools/testing/selftests/damon/damos_apply_interval.py | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> > index 0ad110be0fb9..127253f29c9f 100755
> > --- a/tools/testing/selftests/damon/damos_apply_interval.py
> > +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> > @@ -49,6 +49,12 @@ def main():
> >              print('stats update failed: %s' % err)
> >              exit(1)
> >      schemes = kdamonds.kdamonds[0].contexts[0].schemes
> > +    if schemes[0].stats is None:
> > +        print('access_memory terminated early: %d' % proc.returncode)
> 
> It's unclear if it is due to access_memory is terminated.  Let's just say stats
> are not collected.
> 
> Also, what if the second scheme's stat was collected?  Shouldn't we test both
> schemes's stats fields?
> 
> > +        err = kdamonds.kdamonds[0].stop()
> 
> You can use kdamonds.stop().  Also, because this is 'vaddr' mode, DAMON will
> automatically be stopped after access_memory is terminated.  So this is not
> really needed in my opinion.
> 
> > +        if err is not None:
> > +            print('kdamond stop failed: %s' % err)
> > +        exit(1)
> 
> I think it makes sense to skip instead of fail.
> 
> 
> Thanks,
> SJ
> 
> [...]
> 


Thanks,
SJ

