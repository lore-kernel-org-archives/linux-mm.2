Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C856606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jurkLIK+
Received: by kanga.kvack.org (Postfix)
	id 6F26F6B05B2; Thu, 17 Dec 2026 09:55:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CA426B05B6; Thu, 17 Dec 2026 09:55:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E0916B05B7; Thu, 17 Dec 2026 09:55:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 36D556B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:55:08 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B686B160268
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:55:07 +0000 (UTC)
X-FDA: 85553772654.01.66D603B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1B94EA000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:55:05 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jurkLIK+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797519306;
	b=YaWLKzQwohuBs+ptpIFF8G52w0vLcgWMWuAru1/Q6gSelUsIH6b/vqWTqTo17nXqGINf+Y
	wBAfsTPpiRA/Y6sX2h03+6vM6mso07yfWOqGWM3USMH5a1ojGWoo2wtOyKWHBkLDdBCba+
	Q6QtX5ezQOvJsklPosMxcDeHSigHg74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797519306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CeAWjrzomQF1tXfQXr1+Lgs4S6Ei0PK1pwOJWzwF5dk=;
	b=IqJaNgEjX0s1a60d4QiLHCbGMVRG578JQWG6hslUkIk3jAy27eFKIumPsh9n/tI86/fyAn
	AyWd0EmqLWRs4abcOxcqRjpdEjgKxaXqEPax5hP88BKZHGFHwxLTlGi9mi4aTnZs72G0iX
	14d+4nKfGYDJ9ZzEZiwopwe0F6ktMfA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jurkLIK+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F29F62594;
	Thu, 17 Dec 2026 14:55:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F071F00936;
	Thu, 17 Dec 2026 14:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519305;
	bh=CeAWjrzomQF1tXfQXr1+Lgs4S6Ei0PK1pwOJWzwF5dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jurkLIK+nWl3uangmvnZGIuwy5Q1v3JD6tktJQuvPx384FndmhrE9jMtcoWN7MOn0
	 ca08hyTUzBYrXMVW+XSQcqISaaqzb5ZDOr02bv+72gKAWtiC9fN2jPStELIjIyOHfH
	 tSTHEgSC6k4A2E9ZZ3CHyEHKoLnbXB4es0JayocX2xWijObYPnwvpQ6y9VxqfLBUm/
	 wiSXkgXR4XTYedws3I5yQEsOEXJWLAacGdatS9kY0MsT7htqK9QsXlHFd8akGpSGKt
	 SAKl0ECWVfokzT6Tc9S0pVxDByrWkEfmeH77QhfWDtWOG0ltKjamW9Oeh1OPC6YE5t
	 I/02Ey6/Lz4wQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Thu, 17 Dec 2026 06:54:57 -0800
Message-ID: <20261217145457.170728-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4f8eb47e-e019-49aa-a707-f5954dc86481@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ubk4r9igcadwrksm8yt436ucbbjef91m
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1B94EA000B
X-HE-Tag: 1797519305-106497
X-HE-Meta: U2FsdGVkX1/xHdd6XyxI5FYgdXBaFMlPCAPmdHz6DurcJ/6uHug3y1fb0s2KhETqkyrnK4VseVRpTaF3o0WiBoJ/Yyk/FsP72U+VXSvNe9OxTaecQJxWlpFGCa5JpdyXG6//SeksNwsTrzmC6h9afpnp9XtPm2yhAsZUW4Mv+2KieV1+k6Z4M+vcWltRX03kvZ9Q9Eve6l5RhrkS7SiX+VCcPzjtpn8YEDX6ANlnY+PUU1hM6aHIaOALr/t+gLjjdbn589uxnlrNlRIqKd6fZ84BqoF3Q/T2s3PXtSDx2fdmlL7x5JuNYb1vwo+iPvyhaL0+nLTOZ1zC8fsj7VR/hASNiMvfo53vFzqB0PEm+TXfpJ0bmaQTZNaIrt/0nmB6dPmJNe/za6npRqibB5V1ImpTqOz2bWrYWj3akDSIIovG58r8apUq7XEe+S6Cmoz8Qb7fwDoPcqBmWW/oa86BUTJT4nPIrrb9XJYPmMO9pl95bmF0FVeWRysRsd9vYfI0GVrsy+mrdAG0+hwvqx+s5YzLvoH6yz362zZL4omgCxXYhHVrIJiNtZ0hb8AfAUcnH2D6THLY+El8rPo95BEFQuuZ7U6f6ZvYs7Z3OMLLyEWi5WAaTUz+wWfIxpdXF+kBuZHtLqnRXn6HOhDCJ170RfoL/orB7iWdT0MM4D/tq0ZWRJYTQ48JkJtJaYLlj6hEWTjtuJFUeZfraxiGjJ5/n6W8tp/OMkYYXePwfHCgrvNHw8YfytWtPCA0NdljFskto8PnFfDyEgNQBUsu14R3CmwMXMyKeCI+1yc7lIZ/5odODDFeJWGXI1D33bO2XAtE82p17d4EyVb2/viBz8EEZOGHdihrlN6S9qcL9GzNesxI9n/+GiImvlR4xjwtfVVoM83GGDfTp/BHFmiHkfEzxQQDKE5ssyHOsDWp4zYORd2WtPY3kl11y1EtibTtqi5YC2xjzS+HCe99GyFKk1D
 KOM3kqAK
 0Zd22Z97C0knTNGJGwe72aIq4AktzVSzKwybbFi5uPE8iiqnJS++KAo5lJqYp1D8J/zo6GjPdDeraHj0wYoxh4ZkonjBjj0a3wlwQ4FlGqpi3j1hNV0l0HLXP7LpF/xfkzKTaYZnxd7xma0651lEtUDKzzpj077qihrd1DjwDgN82ClX4DyjBXUxZuUbkv4bgngsjlWmzotuiIiXPABxbZUVPans+LK3MmBZP+lBWvoY9wMYKJg2A4+OfVPBK1ACB496rR1m7Hw3acT14ttTnYScdlafDVQwhhqX3TPCLYIkK+Hj7l1E7zyYQBS/xU/RpHOKrNCVabmJcAh6Mf+/yS5CME0n+zzmojYflndtx3h1Qel721ZjZv6hL3JCQmLMP/L9AxEld3Vmk+PMrcc2E8koRPFvHvhUwDHZ4wFxZQ5hTvE3EazpeYvQbUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 21:33:03 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi SJ,
> 
> On Tue, Dec 15 2026 at 6:58:20 AM -0800, SJ Park wrote:
> > On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li <lienze@kylinos.cn> wrote:
> > 
> [...]
> > 
> > Why move the code?  It seems an unnecessary big change to me.  Can't we just
> > skip instead of failing for any drgn execution failures?
> 
> It's a long story.  My initial local version did what you suggest:
> used the status return value to signal the ksft_skip, and stopped the
> kdamonds at the call site, like this,
> 
> 8<------------------------------------------------------
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py
> @@ -11,7 +11,7 @@ def dump_damon_status_dict(pid):
>      try:
>          subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
>      except:
> -        return None, 'drgn not found'
> +        return _damon_sysfs.ksft_skip, 'drgn not found'
>      file_dir = os.path.dirname(os.path.abspath(__file__))
>      dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
>      rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
> @@ -238,6 +238,11 @@ def assert_ctxs_committed(kdamonds):
>                  exit(1)
> 
>      status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
> +    if status == _damon_sysfs.ksft_skip:
> +        print(err)
> +        kdamonds.stop()
> +        exit(status)
> +
>      if err is not None:
>          print(err)
>          kdamonds.stop()
> ------------------------------------------------------>8
> 
> There's also an almost identical block in sysfs_no_op_commit_break.py.
> So I factored that block out so both could use it, and put it in
> _damon_sysfs.py, like this,
> 
> 8<------------------------------------------------------
> --- a/tools/testing/selftests/damon/_damon_sysfs.py
> +++ b/tools/testing/selftests/damon/_damon_sysfs.py
> @@ -19,6 +19,14 @@ if not os.path.exists(sysfs_root):
>      print('Seems DAMON disabled?')
>      exit(ksft_skip)
> 
> +def drgn_available():
> +    try:
> +        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
> +    except:
> +        print('drgn not found')
> +        kdamonds.stop()
> +        exit(ksft_skip)
> +
>  def write_file(path, string):
>      "Returns error string if failed, or None otherwise"
>      string = '%s' % string
> 
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py
> @@ -8,10 +8,6 @@ import subprocess
>  import _damon_sysfs
> 
>  def dump_damon_status_dict(pid):
> -    try:
> -        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
> -    except:
> -        return None, 'drgn not found'
>      file_dir = os.path.dirname(os.path.abspath(__file__))
>      dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
>      rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
> @@ -237,6 +233,8 @@ def assert_ctxs_committed(kdamonds):
>                  kdamonds.stop()
>                  exit(1)
> 
> +    _damon_sysfs.drgn_available()
> +
>      status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>      if err is not None:
>          print(err)
> ------------------------------------------------------>8
> 
> But, there's still a problem you see.  drgn_available() can't stop the
> kdamonds, so I had to call kdamonds.stop() outside it anyway.  That's
> how the patch ended up the way I sent it.
> 
> So if we exit(_damon_sysfs.ksft_skip) on any drgn execution failure,
> the kdamonds.stop() has to happen inside dump_damon_status_dict(),
> which feels a bit out of its scope.  I'm okay with either way, though
> -- happy to go with yours.

Thank you for clarifying, Enze.  But what I am suggesting is changing the drgn
error handlings.  E.g.,

'''
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -51,7 +51,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('before-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)

         kdamonds.kdamonds[0].commit()

@@ -59,7 +59,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('after-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)

         if before_commit_status != after_commit_status:
             print(f'before: {json.dumps(before_commit_status, indent=2)}')
'''


Thanks,
SJ

[...]

