Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D423D606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HAKxpP9H
Received: by kanga.kvack.org (Postfix)
	id F13136B05B3; Wed, 30 Dec 2026 04:26:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE9B26B05B4; Wed, 30 Dec 2026 04:26:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFFC06B05BF; Wed, 30 Dec 2026 04:26:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B9C0B6B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:26:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 25FB380B2E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:26:02 +0000 (UTC)
X-FDA: 85600117764.25.93D8597
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf07.hostedemail.com (Postfix) with ESMTP id C09D740007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:25:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HAKxpP9H;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf07.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622760;
	b=KPqAq+PgRKFEky/zmJSO7cmnB07Y1hPhu2yKbMX9SyL5nKWxY3Bit0ewKw5KcqSGg+RJb/
	u0Y8N6KkmQA2YABsYaZJwLQ2PxwR6c9D6Y2qbVVcREikb9VkaZBzg9QHFBOw6mY8AsPYsD
	/LoCnMCczea+ybpO4hTYRLIh7O83cWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
	b=npGq/2M49HW3WNIAJ90DYBxoBtUbLbypb5hN1aHA7rgy30DwPCrc2oCNpnkIe/mbEmSdvC
	wjPj3PoqKDTqPx1dOPhtAKSpqBoObhYJ/xH6oK+lQArDMJUJOVKsTGn7jwaV3n7u+8OWdU
	zxEXKzM4ZfgZiO5nQ++L5MzKLbZRchU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HAKxpP9H;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf07.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622759;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
	b=HAKxpP9HsTw1/OHEHRK4PECOAfWVf3UAs0mzClhlSbMhz93YkAEAFQ5cx78CtIHDiNXmcd
	il+Koq+cpjACBxUGl/NwVBbfixznq72QC09ovm7Fu7dpxsFzh2efCiOJ8J2dXounhbyWnc
	97xc/2s38jdmhW4wM7mPW3yeAAgqBFE=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-54-FP6g5YsoNUavD-FJ5x581Q-1; Wed, 30 Dec 2026 09:25:55 +0000
X-MC-Unique: FP6g5YsoNUavD-FJ5x581Q-1
X-Mimecast-MFC-AGG-ID: FP6g5YsoNUavD-FJ5x581Q_1798622754
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8ea828e2415so4132724b3a.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:25:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622754; x=1799227554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
        b=UEUFe7ZcmnSZteaeMXgiOLhzDULk+azRTUtyNKwQa+qbvvOGuCx0vy6mQNtbSL8bbI
         nBPadGw42YnAZbcghj8D/2vMqeAOLI5H27tJHNl1tcHzcLY2EStsdlncO8C4zpq4DH18
         pNLNz7kvGzqomXvXJlijKVrE3vSJRl6aHQ4BOQ9zSv3qB21IMZnUWrWNvxBICiwIuyrh
         Ghy+O52AMV2WfUuxcSvqZtx0rLJGg2NYgVlqsQLoTUU1hkFj+Suho7bFvsxRt9EU9ir9
         kcpHKVkXsspoTaLotigkcBs9IlcVgN5+4e7eMUA/vaMQiGYx7ezha6DcdmhN7fFFdQz2
         Pr3g==
X-Forwarded-Encrypted: i=1; AL+hErG44jD98Fvo20G+JyqIe1SBEz2/hn+X8+vH8t/qIRpi9mPCAxwfUV1xVFsglPRV37NiBI15c89n1Q==@kvack.org
X-Gm-Message-State: AB4q+uGEw8sESFckvtTzIpvjeBHomDoRlG5lwLmucdTHNroX8Iw5LlkY
	FoCjoNV7yhCXlhRxol1pYqPdMsT8Nh72Ph1DVV/FtKQIiEDVJQrSdngJLBWB5pHpn98DHlSbR42
	NjxzZv5B9iVr+PxK/8NC8+xb3rEurxdv/CsKoadR5s5Epeyex+GRd
X-Gm-Gg: AZFdTZdrDaW7k5J1/+nDhxro738QZYxFSnnlaiyvaGIrJws3i0Uwhw4YnuJZl44W/SJ
	IBvxrU7FSw09QtKHmGxpiVJvtu+7xEhcoWBo1QiSaALLB1XwI7fPG0mzsdFHlXUBIKxGFEns9+M
	XfT3/lbBUCBYC+3XZ1tLpimlesk2O2j9LNLxNUWOWEoZOBDeBFD1FG1SXbEp0j91dVqC80gOT/I
	KqGAWCIwhpxYR4RCRYr2IPlhIXinKFXt0tGstrBDJ0xKusMKArEAEI5Rbg98uU0pBfEINvQrDdI
	/UOOnA8Aq8evll+iZiVumtvrtg9RgtWeFqWEehzlZ+IoGF25HUwaswnX882oJmCwoD8gJH7imZ4
	cyfO8iuOUk7sl9Oi7HlZEfl8DSY81LDdPRq7Sb+aqk836jKfs0zGtvzQl8XbgMGI/QeKG6/S7nO
	33oAquCFaW6EhJP4l2Uq8zipctr/C12QqdL8q/PpUTEmgtFhbNjM6m0cQ=
X-Received: by 2002:a05:6a00:801a:b0:8f2:406f:9a91 with SMTP id d2e1a72fcca58-8f274d87c41mr19572912b3a.33.1798622754274;
        Wed, 30 Dec 2026 01:25:54 -0800 (PST)
X-Received: by 2002:a05:6a00:801a:b0:8f2:406f:9a91 with SMTP id d2e1a72fcca58-8f274d87c41mr19572887b3a.33.1798622753770;
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm23818708b3a.50.2026.12.30.01.25.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Message-ID: <f4d1b9f8-cbb5-42d4-9444-4fb8f51de998@redhat.com>
Date: Wed, 30 Dec 2026 14:55:43 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: L_SbjxBSLmx_sXspMtA0Y1GZseRLUV5rPB33n2dVf8Q_1798622754
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xtfoxtdb1eg5ub7798aus3f4pjwbwzz1
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C09D740007
X-Rspamd-Server: rspam07
X-HE-Tag: 1798622759-738044
X-HE-Meta: U2FsdGVkX1+E48V7pkFwGS1Toep4VuypQWBKPyY1NI15uLzGWLptoc+U9jZ0B75jMTuxNkgKoRygtEl10Z11IESXMoVL0tissYgZf3NhGUznfIbddtawLDrtyeOklIESx3+t3ntrRcpiij+UCjXz1ordC/O3gDKmpLxZPlYhY95YMHCmpGW0g8cLfbXy8LBJ5BD/0d5bYo3yOWk6MPm+vWzjnl/juzYTO3mTx2auKOg7+FHnbWfU+d9NqJJUiap176dkp+Es1NWgRiCEsgaCHSfJHIn0uk4tQ3bhMd+CIaReQerxSSNyYvdxncn8BCNUW5FjZhN3AqZm7WN6Ht7WKmR0KCodzxGpj35mnPuZVr4ZosICo/TvTynEbqnmMzpU100Cex/sJwaIS4rs4B8J6fQ4VchKyDd6KE/OTYzlJBIHeJiJE+nWitxUa6aHadv0zA1LPPlwZ7wEBnL4NagP6RrG+Tq3PbxWIfm6e/jSn+oIcEadOHUZV1NYZTLqhfDimISIP5uCUt6PdZPhsgeYK/TCwL3rj7JOkgqVi3oqlZupI5qGd3VIxV+2XR5NBKNtB1GGIeMPle/CQwicBvGO1SzxLy2Rvo5K5Od5Q8qWjvKpvkOrB4tVHes4Tc4vhOIPpi7dJNQ9bNC3QihwLXyiMC8Lx0jAXBJQvLFcSJ9svaci9kz7j+ha1Z9vkIyM9NlwiH0TxGBa1geo91N1al7gJ5EOiks+e5wJzEJTJWNz1bIyZCx5fkZl/Hjfeb0PY9v4ogItsp2eai+oH3sa9UOXIQ8uHSQGOsDVIZus2XmN5U/WGkvqN09xJs6rzJ63HKfhx7UW4LkbvU77bDBcDI5zZgueirQgnHUfUztoet+falnNYUyfTB1aLVvjlyO6w4oNkC42qk0baVGsgFAvbYnDqmel9pRQ6fSLo0JZ8msgLBGfpZApxbdO24EaxVFZldwEpyNThV4KqoqP/0/IHTR
 mIDiSqf1
 oWr0aiKClKRgqu4xvo3l9ptjNrIVcV3Y/tXFnB26K3hJtr6TajPMsn9xhEnEMVwh7z08qpWH4icSrurpGPC+DbNbXm/XgkfiJYRu+KwdBXJ17twKAEXAJq/3W8j1fyrJhDx7FnVypML4F65HZtByHxlkMveiva4REkIYIbxxm1YZB/SgW3f3CKJoSSsJbtWxuIpSJ1iN5aHLhUalo+Z+kNDdRtExcFZODmdUUw79T7i3222LD9RJBIGNmkQu55g2xxi06Nkz3NDB+F+Xr8F/P2KEPDfM9TW4QEM8beGRr9k43qziANrRTWuusLcq1/7FiBtOe2U5A3BittzXOYi+714fP/Rz03ocso4/ojk1RmdeeLj+l12VCE2SJYxrM37n2MvMtXUR29raXYrzzTEGf7bi6bPDNJ0/kptyMVVXIvMw9H490wYxB/sZn+uMVL1XdMKIfpOGeRpAUN2lq7buCPTHdh3kxAwc8SGNrpq9a6PWcjqrLYxrZZ/p/r5FdJKoiiFkShj0YXB0e9cyKfWwU0fF/sqHi+5oo2EjPuY6HgbtCxh55OzWFD3uqIRE0nXYskoCFNsnJUkqVO+HphY3EVnqxcDF46LI0bvvtDHxUFrc6mJlxAYmbUsT7sA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 9:50 pm, Chris Down wrote:
> Extend the handover stats test to cover the new files. On the first
> boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
> sizes 0. After the kexec, the handover should be revived and
> liveupdate_num should be 1.
> 
> restored_size should grow by at least a page each time a memfd is
> retrieved or dropped. The memfd in the unclaimed session is retrieved
> last, once everything else is done.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  .../selftests/liveupdate/luo_handover_stats.c | 78 ++++++++++++++++---
>  1 file changed, 69 insertions(+), 9 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> index 4c23ad0c140d..8e6ca20448b8 100644
> --- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
> +++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> @@ -10,6 +10,7 @@
>  #include <libliveupdate.h>
>  
>  #define LUO_DIR "/sys/kernel/liveupdate/"
> +#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
>  
>  #define SESSION_CLAIMED "stats-claimed"
>  #define SESSION_UNCLAIMED "stats-unclaimed"
> @@ -34,13 +35,13 @@ static struct {
>  	unsigned long long files;
>  } before_open;
>  
> -static void read_luo(const char *name, char *buf, size_t len)
> +static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
>  {
>  	char path[128];
>  	ssize_t n;
>  	int fd;
>  
> -	snprintf(path, sizeof(path), LUO_DIR "%s", name);
> +	snprintf(path, sizeof(path), "%s%s", dir, name);
>  	fd = open(path, O_RDONLY);
>  	if (fd < 0)
>  		fail_exit("open %s", path);
> @@ -60,6 +61,11 @@ static void read_luo(const char *name, char *buf, size_t len)
>  		buf[n - 1] = '\0';
>  }
>  
> +static void read_luo(const char *name, char *buf, size_t len)
> +{
> +	read_sysfs(LUO_DIR, name, buf, len);
> +}
> +
>  static void expect_state(const char *state, const char *expected)
>  {
>  	if (strcmp(state, expected))
> @@ -67,13 +73,13 @@ static void expect_state(const char *state, const char *expected)
>  				   expected);
>  }
>  
> -static unsigned long long read_number(const char *name)
> +static unsigned long long read_number(const char *dir, const char *name)
>  {
>  	unsigned long long val = 0;
>  	char buf[32];
>  	char *p;
>  
> -	read_luo(name, buf, sizeof(buf));
> +	read_sysfs(dir, name, buf, sizeof(buf));
>  	for (p = buf; *p >= '0' && *p <= '9'; p++) {
>  		if (val > (ULLONG_MAX - (*p - '0')) / 10)
>  			break;
> @@ -81,19 +87,45 @@ static unsigned long long read_number(const char *name)
>  	}
>  	if (p == buf || *p)
>  		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
> -				   LUO_DIR, name, buf);
> +				   dir, name, buf);
>  	return val;
>  }
>  
>  static void expect_count(const char *name, unsigned long long expected)
>  {
> -	unsigned long long val = read_number(name);
> +	unsigned long long val = read_number(LUO_DIR, name);
>  
>  	if (val != expected)
>  		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
>  				   expected);
>  }
>  
> +static void expect_kho_state(const char *expected)
> +{
> +	char state[16];
> +
> +	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
> +	if (strcmp(state, expected))
> +		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
> +				   state, expected);
> +}
> +
> +static unsigned long long kho_size(const char *name)
> +{
> +	return read_number(KHO_INCOMING_DIR, name);
> +}
> +
> +static unsigned long long expect_more_restored(unsigned long long prev)
> +{
> +	unsigned long long restored = kho_size("restored_size");
> +
> +	if (restored < prev + getpagesize() ||
> +	    restored > kho_size("preserved_size"))
> +		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
> +				   prev, restored);
> +	return restored;
> +}
> +
>  static void expect_counts(unsigned long long retrieved,
>  			  unsigned long long dropped)
>  {
> @@ -118,8 +150,8 @@ static void read_before_open(void)
>  	}
>  
>  	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
> -	before_open.sessions = read_number("incoming/sessions/count");
> -	before_open.files = read_number("incoming/files/count");
> +	before_open.sessions = read_number(LUO_DIR, "incoming/sessions/count");
> +	before_open.files = read_number(LUO_DIR, "incoming/files/count");
>  }
>  
>  static void expect_before_open(const char *state, unsigned long long sessions,
> @@ -145,6 +177,10 @@ static void run_stage_1(int luo_fd)
>  
>  	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
>  	expect_before_open("none", 0, 0);
> +	expect_count("incoming/liveupdate_num", 0);
> +	expect_kho_state("none");
> +	if (kho_size("preserved_size") || kho_size("restored_size"))
> +		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
>  
>  	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
>  
> @@ -178,11 +214,16 @@ static void run_stage_1(int luo_fd)
>  
>  static void run_stage_2(int luo_fd, int state_session_fd)
>  {
> -	int claimed_fd, err, mfd, stage;
> +	int claimed_fd, unclaimed_fd, err, mfd, stage;
> +	unsigned long long restored;
>  
>  	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
>  	expect_before_open("pending", 3, 4);
>  	expect_counts(0, 0);
> +	expect_count("incoming/liveupdate_num", 1);
> +	expect_kho_state("revived");
> +	if (!kho_size("preserved_size"))
> +		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
>  
>  	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
>  	if (stage != 2)
> @@ -197,6 +238,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  	if (claimed_fd < 0)
>  		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
>  
> +	restored = kho_size("restored_size");
>  	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
>  				       MFD_RETRIEVED_DATA);
>  	if (mfd < 0)
> @@ -204,6 +246,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  			  MFD_RETRIEVED_TOKEN);
>  	close(mfd);
>  	expect_counts(2, 0);
> +	restored = expect_more_restored(restored);
>  
>  	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
>  				       MFD_RETRIEVED_DATA);
> @@ -225,6 +268,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  	close(claimed_fd);
>  
>  	expect_counts(2, 1);
> +	expect_more_restored(restored);
>  
>  	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
>  	if (luo_session_finish(state_session_fd) < 0)
> @@ -233,6 +277,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  
>  	/* Finishing the state session must not drop anything. */
>  	expect_counts(2, 1);
> +	restored = kho_size("restored_size");
> +
> +	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
> +		       SESSION_UNCLAIMED);
> +	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
> +	if (unclaimed_fd < 0)
> +		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
> +	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
> +				       MFD_UNCLAIMED_DATA);
> +	if (mfd < 0)
> +		fail_exit("restore_and_verify_memfd for token %#x",
> +			  MFD_UNCLAIMED_TOKEN);
> +	close(mfd);
> +	close(unclaimed_fd);
> +	expect_counts(3, 1);
> +	expect_more_restored(restored);
>  
>  	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
>  }

-- 
Regards,
Mukesh Pilaniya


