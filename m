Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9193F606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEviRqKM
Received: by kanga.kvack.org (Postfix)
	id B1DB46B05BC; Thu,  3 Dec 2026 15:19:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF5226B05C2; Thu,  3 Dec 2026 15:19:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A32ED6B05C3; Thu,  3 Dec 2026 15:19:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C6026B05BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:19:15 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E677FA6FAB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:19:14 +0000 (UTC)
X-FDA: 85503786228.30.C291A23
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 61553A000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:19:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dEviRqKM;
	spf=pass (imf25.hostedemail.com: domain of sergeh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sergeh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796329153;
	b=8RCLU9I6rXbAueBiC+8r/0nHV9eZJeTyMx9uGltc4fKuBGlWUGMo3La3WqCQeLwdSuyF8M
	JAXybLK13RC2uJzgAikAdSeF/HPGc4O5iBzdInBIS82p0DT6jKRb7uBslbOtFjnGJKEo5q
	JrCi3Kwb9JFS+CyzSjIYWmPfzf8bmCE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796329153;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pcMmjHhvXqBmmeV9che86vieUv1h+RDU2bp/KSd3Uzs=;
	b=5ciT7LBRbsrCC3uqsaFyl2ox79ra4VIoiXaAJlKM8M1KRAU1bfwPrvpJGGXQOecCnzD5ej
	KevSiF5Pvd1JRTVYagsim4dSvIiPIBesl30ZNVkYMRqVKOv9gYPcrDvfcbwjiUos466/z/
	p97tXp9APearh8VgZShRinllu5/xMdI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dEviRqKM;
	spf=pass (imf25.hostedemail.com: domain of sergeh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sergeh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01D9F61829;
	Thu,  3 Dec 2026 20:19:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95EF01F0092B;
	Thu,  3 Dec 2026 20:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329152;
	bh=pcMmjHhvXqBmmeV9che86vieUv1h+RDU2bp/KSd3Uzs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dEviRqKM/7flSGjOEXNM3+V1UpVAg6ljeWC0hPkAsQIVzwuN1chqHnX1VY7+tr7eb
	 FdMpxRDqpcn2685ZhGvl8c7/yBKefDvuNgoAp+W0+KvuucKWOqgjRmE2rI0LPvGeCK
	 y7X+3R4RgoFruNDL9kwLEFyyx9N9sRNzj7ci+pVY2mRgD+M2x6K+yIFpIMkFoVcNla
	 Vc55T1527Hj5EbB8kgi40NyXzWyQ+dfRfCr55BCYXhTcuEXxDiKmYH59GB5Y/0gyjg
	 BcBwAkJfIEvveiWHRyt8JSMt35Ki4Hw8h0fY1bVyzPz38mWF6T5kOyVOIxQKi1ngdt
	 MeI5FGvqYvoRw==
Date: Thu, 3 Dec 2026 14:19:08 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Jann Horn <jannh@google.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org,
	selinux@vger.kernel.org, Kees Cook <kees@kernel.org>,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH RFC 05/19] selinux: close inherited files that can't be
 replaced
Message-ID: <axHOvIfE7wtTmC0f@shallyn-amd>
References: <20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org>
 <20261124-work-exec-update_lock-v1-5-e489035395b8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-work-exec-update_lock-v1-5-e489035395b8@kernel.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rrdscsdzz1h61tx6fdoc5fghpsgps3ux
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 61553A000A
X-Rspam-User:
X-HE-Tag: 1796329153-577089
X-HE-Meta: U2FsdGVkX191TcZUN5eLE+s4sTEdEb8TAKivJmfhUOWSKLTRQxCUCO8p4iMmRVBn95UmoeMvQqhfmq8vAAz34OG93Pz8BRXw4R+QyLdToZD3gFQTVZR4PTvqyPr+xfbfkr3qg0x/mswMYl4lojapK8fungs6cODHty1YSWpdesxHSd4ahejhAGLljzo3mCP4x+1UL3YzRhFU4xcVoKV2miHUa/bUzGrPV8y9V/EmGuhGZvtmIcehcVgvHv315JCXU+b73DL5f3lEKzDrwjcRQtN11fGBjO13BJssj2B11Nnjb1gEwESmAsueEEvu41n6cWUN/JBjEykpjpFpjAgcz0MC1qiIvgAufR/s3AeWZXQRfjN+b364snMngoSBAB11gi5hQs3vbsikjTDbV+YERD8jqdzsgCjeTdIUAA8s3hxffXGrDqsXdRbX62gaKtHu6wRAIm56hlZLvK6ZlGEkWviMiugLC9jyTfqMtvTPXgkyX/j4ryloLgkG73SM8QK473mMUw9JH4dC9Wks4i4erXI5Ep+qEGF62aNkibwH2Whu+Gik7c1SHpdG61yOoB5uoWeXofJShA47tmGjm6hplN81nxK8ymYn1QV6fGOBHvxgPGm2CtTuS2NfnnTRC1ThbLKoKsAkEJkyVPAOUrEiXgg1hYFYAN6nvFqdln+qDBf4OrmIInGZ3laA153lUp16hzC/r2T3cqVdHln3clFhN8cV9l43hR0MWg1VrbrJeXaoXZoUeTGm5YPPAG4yv+osT84v0TGoe+rFQMPa0vAa7DOriVbTukq4xsdhGGyv1S4tdadvpWbcAKzQRtmS3bME8U3nYM/iaOLzdsJL+3TwlogRFCk8lM9Uq9sLg05MOFi+VhCrNMDOPzwcxW8l6l4GXrpSACf3brVj7lwj/lR1j8BKCnNDGYmBQ7RfgjoPltJ7pxeYxBY177V2xdQGwdxiw1zSENmD2AC3BonRFk3
 Lxj/Lz9S
 zMpZ4/s3gSfC2PNJBKcqC1Ou24xbVpPjfYwubwFcwnLeKFfYyY+oBg1+9cocBbrBaPiNRGUTuU7rW40SjeRpkOpfIICalMUzsZqBSruBDuqbLogmR7Xqr8kaNNm0bGfQrSIhx38sH40fCYboHwVU0YS314r10QdXpQtt/8Cdf+8tldaR29xvvK3nyBWQW6y7Obk6KnfNPj/rlQXP1fJKRwG/1T3rGj24Sb7l9BH0WSw6b/2icMSxlqhcv8Kq8Irlh3BLZzmlqIsmH4dNjyfuvbt51xKZCaVrOc3wNIVrzN4ZMt6HTmugzDGrMxn+8leYoxTp7tBO36ZqyYKzkhQMFwOtp/lZdyWFU9JFNybPJxuTOvZFxTbzXdLHJY5flG0gilBLpLNtCPGXqgUYSTDfEWiGCG/k1bs2o4pVMZs45Bof84XM1IRMCKHl6rAjlfGfqSln7O+XP+DAqvGxK7lD032KZ9abXwVSBhaRmRYeI/LioZNJrmJ58KU3q1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:58:28PM +0100, Christian Brauner wrote:
> When an exec transitions to a new SID flush_unauthorized_files()
> replaces the inherited files the new SID isn't allowed to use with the
> null device. It uses replace_fd() for that and ignores the return value.
> 
> replace_fd() refuses a file descriptor at or above RLIMIT_NOFILE. And a
> task can lower its own soft limit as it likes. So a task that sets
> RLIMIT_NOFILE to the number of a file descriptor right before the exec
> keeps that file open in the new image:
> 
> 	fd = open(path, O_RDONLY);	/* 3 */
> 	getrlimit(RLIMIT_NOFILE, &rl);
> 	rl.rlim_cur = fd;
> 	setrlimit(RLIMIT_NOFILE, &rl);
> 	execve(...);
> 
> The new SID still can't read from the file as that is checked again on
> every use. But it holds on to the file and what isn't checked on use
> like lseek() works.
> 
> Before commit ee97cd872d08 ("switch flush_unauthorized_files() to
> replace_fd()") the file was closed first and stayed closed if its file
> descriptor couldn't be allocated again. So close the file if it can't be
> replaced.
> 
> Fixes: ee97cd872d08 ("switch flush_unauthorized_files() to replace_fd()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

> ---
>  security/selinux/hooks.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 9950f89dfaa23..4ec9ec723cacc 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2521,7 +2521,9 @@ static inline void flush_unauthorized_files(const struct cred *cred,
>  		devnull = NULL;
>  	/* replace all the matching ones with this */
>  	do {
> -		replace_fd(n - 1, devnull, 0);
> +		/* replace_fd() fails for an fd at or above RLIMIT_NOFILE. */
> +		if (replace_fd(n - 1, devnull, 0) < 0)
> +			close_fd(n - 1);
>  	} while ((n = iterate_fd(files, n, match_file, cred)) != 0);
>  	if (devnull)
>  		fput(devnull);
> 
> -- 
> 2.53.0
> 

